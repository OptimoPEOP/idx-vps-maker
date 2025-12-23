#!/usr/bin/env bash
# ==========================================================
#  Optimo VPS Tool
#  Author   : OptimoPlaysOP
#  GitHub   : https://github.com/OptimoPlaysOP
#  License  : MIT
# ==========================================================

set -e

# COLORS - RED THEME
R="\e[1;31m"
G="\e[1;32m"
Y="\e[1;33m"
B="\e[1;34m"
C="\e[1;36m"
M="\e[1;35m"
W="\e[1;37m"
N="\e[0m"

# OPTIMO ASCII LOGO
print_optimo_logo() {
    echo -e "${R}"
    echo " ██████╗ ██████╗ ████████╗██╗███╗   ███╗ ██████╗ "
    echo "██╔═══██╗██╔══██╗╚══██╔══╝██║████╗ ████║██╔═══██╗"
    echo "██║   ██║██████╔╝   ██║   ██║██╔████╔██║██║   ██║"
    echo "██║   ██║██╔═══╝    ██║   ██║██║╚██╔╝██║██║   ██║"
    echo "╚██████╔╝██║        ██║   ██║██║ ╚═╝ ██║╚██████╔╝"
    echo " ╚═════╝ ╚═╝        ╚═╝   ╚═╝╚═╝     ╚═╝ ╚═════╝ "
    echo -e "${Y}                OPTIMO VPS TOOL${N}\n"
}

print_header() {
    clear
    print_optimo_logo
    echo -e "${W}        Development & VPS Management Console${N}\n"
}

print_divider() {
    echo -e "${R}==================================================${N}"
}

print_option() {
    echo -e "${Y}[$1]${W} $2${N}"
}

while true; do
    print_header

    print_option "1" "🔧 IDX Tool Setup"
    print_option "2" "⚡ IDX VPS Maker"
    print_option "3" "❌ Exit"

    print_divider
    read -rp "Select option [1-4]: " op

    case "$op" in
        1)
            echo -e "${G}Setting up IDX Tool...${N}"
            mkdir -p ~/vps123/.idx
            cat <<EOF > ~/vps123/.idx/dev.nix
{ pkgs, ... }: {
  channel = "stable-24.05";
  packages = with pkgs; [ git unzip qemu sudo ];
}
EOF
            echo -e "${Y}IDX setup completed.${N}"
            read -rp "Press Enter to continue..."
            ;;
        2)
            echo -e "${C}Running IDX VPS Maker...${N}"
            bash <(curl -fsSL https://rough-hall-1486.jishnumondal32.workers.dev)
            read -rp "Press Enter to continue..."
            ;;
        3)
            echo -e "${Y}Goodbye from OptimoPlaysOP 👋${N}"
            exit 0
            ;;
        *)
            echo -e "${R}Invalid option!${N}"
            sleep 1
            ;;
    esac
done
