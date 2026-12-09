# The following lines were added by Docker Desktop to add commands to your PATH.
export PATH="$PATH:/Users/shaggyz/.docker/bin"
# End of Docker Desktop section.

export EDITOR=nvim
export VISUAL=nvim
# export BROWSER=firefox
export TERM=xterm-256color

# Prompt
parse_git_branch() {
    [ -d "$CWD/.git" ] && return
    # This expects a branch named in this form 'feature/ABCD-1234-add-new-feature'
    BRANCH=`git branch 2> /dev/null | grep -e '^* ' | egrep -Eo '([A-Za-z0-9\/\-]+)'`
    [ ! -z "$BRANCH" ] && echo "[$BRANCH]"
}

export PS1='\[\033[01;32m\]\u@\h:\[\033[01;34m\]\W\[\033[01;33m\]$(parse_git_branch)\[\033[0m\]\$ '

# Man pages counter and %
export MANPAGER='less -s -M +Gg'

# Man in full color
man() {
    LESS_TERMCAP_md=$'\e[01;34m' \
    LESS_TERMCAP_me=$'\e[0m' \
    LESS_TERMCAP_se=$'\e[0m' \
    LESS_TERMCAP_so=$'\e[00;40;33m' \
    LESS_TERMCAP_ue=$'\e[0m' \
    LESS_TERMCAP_us=$'\e[01;32m' \
    command man "$@"
}

# Bash aliases
[ -f ~/.bash_aliases ] && source ~/.bash_aliases

# Bash tools
[ -f ~/.bash_tools ] && source ~/.bash_tools

# Claude bash
[ -f ~/.bash_claude ] && source ~/.bash_claude

# Poetry
export PATH="~/.local/bin:$PATH"

# WSL
[ -f ~/.bash_windows ] && source ~/.bash_windows

# Define the "Safe Clear" logic
# We use $'\n' and $'\e' to ensure Bash handles them as control codes
safe_clear() {
    local lines=$(tput lines)
    # Print newlines to push content into scrollback
    for i in $(seq 1 $lines); do echo ""; done
    # Clear the viewport and home the cursor
    printf "\e[H\e[2J"
}

# Alias the command
alias clear='safe_clear'

# Bind CTRL-L to the function
bind -x '"\C-l": safe_clear'


# Only macOS
if [ `uname` == "Darwin" ]; then
    export HB="/opt/homebrew"

    # PySpark reads JAVA_HOME first; openjdk@17 is what Spark 3.5 supports.
    # Its bin must precede /usr/bin, or Apple's /usr/bin/java stub shadows it.
    export JAVA_HOME="$HB/opt/openjdk@17"

    export PATH="$JAVA_HOME/bin:$HB/bin:$HB/opt/postgresql@16/bin:$HB/opt/util-linux/bin:$HB/opt/make/libexec/gnubin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:$HB/opt/curl/bin:$HOME/.local/bin:$HOME/.omlx/bin:$PATH"

    # Fuck apple using zsh as default
    export BASH_SILENCE_DEPRECATION_WARNING=1

    # Machine names
    RAW_HOSTNAME=$(hostname -s | tr '[:upper:]' '[:lower:]')

    # Map the machine name
    case "$RAW_HOSTNAME" in
      "eu-cg42tqpw3j")
        MACHINE_NAME="osiris"
        ;;
      "eu-xt4g2cxqh0")
        MACHINE_NAME="zeus"
        ;;
      "foxy"|"apollo")
        MACHINE_NAME="$RAW_HOSTNAME"
        ;;
      *)
        # Fallback for new machines
        MACHINE_NAME="$RAW_HOSTNAME"
        ;;
    esac

    # nodejs installed with brew (not automatic linking for this package)
    export PATH="/opt/homebrew/opt/node@22/bin:$PATH"
    export LDFLAGS="-L/opt/homebrew/opt/node@22/lib"
    export CPPFLAGS="-I/opt/homebrew/opt/node@22/include"

    # needed to tell CoC where the crypto module is (JS kids getting some fun...)
    export NODE_OPTIONS="--experimental-global-webcrypto"

    # Qt Development
    export QT_PATH=$HOME/Qt/6.11.0/macos
    export PATH=$QT_PATH/bin:$PATH
    export CMAKE_PREFIX_PATH=$QT_PATH/lib/cmake:$CMAKE_PREFIX_PATH

    # Generic paths for versioned packages
    # NODE_BIN=$(brew --prefix node)/bin
    # PYTHON_BIN=$(brew --prefix python)/libexec/bin
    # export PATH="$PATH:$PYTHON_BIN:$NODE_BIN"

    # current machine scripts and binaries
    if [ -d ~/bin ]; then
        export PATH="$PATH:~/bin"
    fi

    # Wezterm
    export PATH="$PATH:/Applications/WezTerm.app/Contents/MacOS"

    # Mysql
    export PATH="$PATH:$HB/opt/mysql-client/bin"

    # Set the PS1 for macOS
    export PS1='\[\033[01;32m\]\u@$MACHINE_NAME:\[\033[01;34m\]\W\[\033[01;33m\]$(parse_git_branch)\[\033[0m\]\$ '

    # rust
    [ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

    # Added by LM Studio CLI (lms)
    export PATH="$PATH:/Users/shaggyz/.cache/lm-studio/bin"
    export PATH="$PATH:/Users/shaggyz/.lmstudio/bin"
    # End of LM Studio CLI section

    # Brew man pages
    export MANPATH=/opt/homebrew/share/man

    # PyCharm's built-in terminal derives LANG from AppleLocale (en_ES —
    # invalid, no matching installed locale) and leaves it blank, which trips
    # bash-completion's internal setlocale reset (LC_COLLATE warning below).
    # Must be set before bash-completion loads. WezTerm doesn't do this.
    export LANG=en_US.UTF-8
    export LC_ALL=en_US.UTF-8

    # Homebrew
    export HOMEBREW_NO_ENV_HINTS=1
    if type brew &>/dev/null
    then
        if [[ -r "${HB}/etc/profile.d/bash_completion.sh" ]]
        then
            source "${HB}/etc/profile.d/bash_completion.sh"
        else
            for COMPLETION in "${HB}/etc/bash_completion.d/"*
            do
                [[ -r "${COMPLETION}" ]] && source "${COMPLETION}"
            done
        fi
    fi

    [[ -r "$HB/etc/profile.d/bash_completion.sh" ]] && . "$HB/etc/profile.d/bash_completion.sh"

    # Enure homebrew prio on path
    export PATH="$PATH:/opt/homebrew/bin"

fi


