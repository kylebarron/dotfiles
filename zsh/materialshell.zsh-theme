# materialshell: a two-line prompt.
#
#   kyle at kyle-desktop in ~/kb/home_tech on main ✗          ⬆ [1d3f05d2]  10:47
#   >
#
# Each time zsh draws the prompt, it cuts the path from the left to the columns
# that line 1 has free, so the path follows the terminal width. Below 100
# columns, line 1 leaves out "kyle at kyle-desktop in".

autoload -Uz add-zsh-hook

# Escape sequences that move the cursor up and down one line, to draw RPROMPT
# on line 1.
typeset -g _materialshell_up=$'\e[1A' _materialshell_down=$'\e[1B'

# Start of line 1: "kyle at kyle-desktop in ".
typeset -g _materialshell_user_host='%F{red}%n%F{white} at %F{yellow}%m%F{white} in '

# Git part of line 1 after the path, such as " on main ✗".
typeset -g _materialshell_git_left=""

# Git part of the right side of line 1, such as "⬆ [1d3f05d2]".
typeset -g _materialshell_git_right=""

# Columns that line 1 keeps free after the path.
typeset -gi _materialshell_reserve=0

# Reads the git status of the current directory, and sets the git parts of
# line 1 and the columns to keep free after the path.
function _materialshell_precmd() {
  local output line branch="" sha="" mark="%F{green}✔" remote=""
  local -i ahead=0 behind=0 left_width=0 right_width=1

  _materialshell_git_left=""

  if output=$(command git --no-optional-locks status --porcelain=v2 --branch 2>/dev/null); then
    for line in "${(@f)output}"; do
      case $line in
        # The commit, or "(initial)" before the first commit.
        ('# branch.oid '*) sha=${line#\# branch.oid } ;;
        # The branch, or "(detached)".
        ('# branch.head '*) branch=${line#\# branch.head } ;;
        # Commits ahead of and behind the upstream branch, as "+1 -0".
        ('# branch.ab '*)
          ahead=${${line#\# branch.ab +}%% *}
          behind=${line##* -}
          ;;
        # Another header.
        ('#'*) ;;
        # A changed or untracked file: the first one is enough.
        (*) mark="%F{red}✗"; break ;;
      esac
    done

    _materialshell_git_left=" %F{white}on %F{blue}${branch//\%/%%} ${mark}%f"
    left_width=$(( ${#branch} + 6 ))

    if (( ahead && behind )); then
      remote="%F{yellow}⬌%f"
    elif (( ahead )); then
      remote="%F{green}⬆%f"
    elif (( behind )); then
      remote="%F{red}⬇%f"
    fi
    (( ahead || behind )) && right_width+=1

    if [[ $sha == '(initial)' ]]; then
      sha=""
    else
      sha="[%F{yellow}${sha[1,8]}%f]"
      right_width+=10
    fi
  fi

  _materialshell_git_right="${remote} ${sha}"

  # The git parts, " × HH:MM", one column of RPROMPT indent and one of gap.
  _materialshell_reserve=$(( left_width + right_width + 8 + 2 ))
}
add-zsh-hook precmd _materialshell_precmd

PROMPT='${${(M)COLUMNS:#<100->}:+$_materialshell_user_host}%F{green}%-${_materialshell_reserve}<...<%~%<<%f${_materialshell_git_left}
%F{white}>%f '
PROMPT2='◀ '
RPROMPT='%{${_materialshell_up}%}${_materialshell_git_right} %F{red}%(?..×)%f %F{white}%T%f%{${_materialshell_down}%}'

# LS colors, made with http://geoff.greer.fm/lscolors/
export LSCOLORS="exfxcxdxbxegedabagacad"
export LS_COLORS='di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43:su=0;41:sg=0;46:tw=0;42:ow=0;43:'
export GREP_COLOR='1;33'
# https://askubuntu.com/questions/466198/how-do-i-change-the-color-for-directories-with-ls-in-the-console
