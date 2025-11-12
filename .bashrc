# ~/.bashrc: executed by bash(1) for non-login shells.

# If not running interactively, don't do anything.
[[ $- != *i* ]] && return

# Enable bash completion if available
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    . /etc/bash_completion
fi

# Source aliases if present
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# Source global definitions if present
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# Setup LS colors if terminal supports it
if tput setaf 1 &> /dev/null; then
    export LS_COLORS='di=38;5;33:ex=38;5;208:fi=38;5;15'
    export CLICOLOR=1
    alias ls='ls --color=auto'
    alias ll='ls -la --color=auto'
    alias la='ls -A'
    alias l='ls -CF'
    alias grep='grep --color=auto'
    alias df='df -h'
    alias cl='clear'
    alias clean='clear'
    alias cls='clear'
    alias lsf='ls -f'
    alias lsla='ls -la'
fi

# Custom colorful prompt
PS1='\[\e[38;5;94m\]\u@\h \[\e[38;5;33m\]\w\[\e[0m\]\$ '

# Dynamic greeting based on time
HOUR=$(date +%H)

if [ "$HOUR" -ge 5 ] && [ "$HOUR" -lt 12 ]; then
    TIME_MSG="Доброе утро"
elif [ "$HOUR" -ge 12 ] && [ "$HOUR" -lt 18 ]; then
    TIME_MSG="Добрый день"
elif [ "$HOUR" -ge 18 ] && [ "$HOUR" -lt 23 ]; then
    TIME_MSG="Добрый вечер"
else
    TIME_MSG="Доброй ночи"
fi

# Function for typing with smooth 4-color gradient
smooth_4color_typewriter() {
    local text="$1"
    local delay="${2:-0.015}"

    # 4 красиво сочетающихся цвета (бирюзовый, сиреневый, розовый, желтый)
    local colors=(45 99 218 220)

    local color_count=${#colors[@]}
    local text_length=${#text}

    sleep 0.3

    for (( i=0; i<text_length; i++ )); do
        local color_index=$((i * color_count / text_length))
        local color=${colors[$color_index]}
        printf "\e[38;5;%sm%s\e[0m" "$color" "${text:$i:1}"
        sleep $delay
    done
    printf "\n"
}

show_server_stats() {
    local uptime=$(uptime -p)
    local load=$(uptime | awk -F'load average: ' '{ print $2 }')
    local mem_used=$(free -h | awk '/Mem:/ {print $3}')
    local mem_total=$(free -h | awk '/Mem:/ {print $2}')
    local mem_percent=$(free | awk '/Mem:/ {printf("%.0f%%"), $3/$2*100}')
    local disk=$(df -h / | awk 'NR==2 {print $3 "/" $2 " used (" $5 " full)"}')
    local ip=$(hostname -I | awk '{print $1}')
    local datetime=$(date '+%Y-%m-%d %H:%M:%S')

    # Get CPU temperature from sysfs
    local cpu_temp_file="/sys/class/thermal/thermal_zone0/temp"
    if [[ -f "$cpu_temp_file" ]]; then
        local cpu_temp=$(( $(cat "$cpu_temp_file") / 1000 ))°C
    else
        local cpu_temp="N/A"
    fi

    echo -e "\e[38;5;240m┌─────────────────────────────────────────────────────────────┐\e[0m"
    echo -e "\e[38;5;240m│\e[0m 🔥 \e[38;5;45m$datetime\e[0m"
    echo -e "\e[38;5;240m│\e[0m 🖥️  \e[38;5;99mUptime:\e[0m $uptime\e[38;5;240m"
    echo -e "\e[38;5;240m│\e[0m 🧠 \e[38;5;218mMemory:\e[0m $mem_used/$mem_total used ($mem_percent full)\e[38;5;240m"
    echo -e "\e[38;5;240m│\e[0m 💾 \e[38;5;220mDisk:\e[0m $disk\e[38;5;240m"
    echo -e "\e[38;5;240m│\e[0m 🌡️  \e[38;5;208mCPU Temp:\e[0m $cpu_temp\e[38;5;240m"
    echo -e "\e[38;5;240m│\e[0m 🌐 \e[38;5;208mIP:\e[0m $ip\e[38;5;240m"
    echo -e "\e[38;5;240m│\e[0m 🚀 \e[38;5;33mLoad:\e[0m $load\e[38;5;240m"
    echo -e "\e[38;5;240m└─────────────────────────────────────────────────────────────┘\e[0m"
}



if [[ $- == *i* ]]; then
    show_server_stats
    smooth_4color_typewriter "$TIME_MSG, $USER! Добро пожаловать в терминал!" 0.015
fi

# User specific environment and startup programs
# (Добавляй свои переменные ниже)
