#!/bin/bash

RED='\033[0;31m'
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BOLD='\033[1m'
NC='\033[0m'

REPO_USER="Iced-Coded"
REPO_NAME="lab"
MIRROR_API="https://git.984893.xyz/api/v1/repos/alex/lab"
MIRROR_RAW="https://git.984893.xyz/alex/lab/raw/branch/main"

spinner() {
  local pid=$1
  local delay=0.1
  local spinstr='|/-\'
  while [ "$(ps a | awk '{print $1}' | grep $pid)" ]; do
    local temp=${spinstr#?}
    printf " [%c]  " "spinstr"
    local spinstr=$temp${spinstr%"$temp"}
    sleep $delay
    printf "\b\b\b\b\b\b"
  done
  printf "    \b\b\b\b"
}

LATEST_TAG=$(curl -s "https://codeberg.org/api/v1/repos/$REPO_USER/$REPO_NAME/releases/latest" | grep -Po '"tag_name":\s*"\K[^"]+')

if [ -n "$LATEST_TAG" ]; then
  BASE_URL="https://codeberg.org/$REPO_USER/$REPO_NAME/raw/tag/$LATEST_TAG"
else
  LATEST_TAG=$(curl -s "$MIRROR_API/releases/latest" | grep -Po '"tag_name":\s*"\K[^"]+')
  if [ -n "$LATEST_TAG" ]; then
    BASE_URL="https://git.984893.xyz/alex/lab/raw/tag/$LATEST_TAG"
  else
    echo -e "${RED}Couldn't find any releases of lab.${NC}\nCheck your internet connection and try again later."
    exit 1
  fi
fi

echo -n "Installing 'lab.'"
(
curl -sL "$BASE_URL/lab" -o /tmp/lab
curl -sL "$BASE_URL/lab-completion.bash" -o /tmp/lab-completion.bash
) &
spinner $!
echo -e "${GREEN}Download complete!${NC}"

sudo install -m 755 /tmp/lab /usr/local/bin/lab

if [ -d /usr/share/bash-completion/completions ]; then
  sudo install -m 644 /tmp/lab-completion.bash /usr/share/bash-completion/completions/lab
elif [ -d /etc/bash_completion.d ]; then
  sudo install -m 644 /tmp/lab-completion.bash /etc/bash_completion.d/lab
else
  echo "Installing user completion..."
  mkdir -p ~/.local/share/bash-completion/completions
  install -m 644 /tmp/lab-completion.bash ~/.local/share/bash-completion/completions/lab
  echo 'source ~/.local/share/bash-completion/completions/lab' >> ~/.bashrc
fi

rm /tmp/lab /tmp/lab-completion.bash

echo "'lab' was successfully installed"
echo "Run 'lab' to get started"

source ~/.bashrc 2>/dev/null
