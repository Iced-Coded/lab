#!/bin/bash

echo "Installing 'lab'..."

curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/lab -o /tmp/lab
curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/lab-completion.bash -o /tmp/lab-completion.bash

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
echo "bach completion was successfuly installed"
echo "Run 'lab' to get started"

source ~/.bashrc
