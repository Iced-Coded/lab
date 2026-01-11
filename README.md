![](https://ci.codeberg.org/api/badges/15998/status.svg)

# lab. - HomeLab Manager Script

A simple bash script to manage Docker Compose services in a homelab.

## Installation

### Automatic Installation

```bash
curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/install.sh | bash
```

### Manual Installation

```bash
curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/lab -o lab
curl -sL https://codeberg.org/Iced-Coded/lab/raw/branch/main/lab-completion.bash -o lab-completion.bash

sudo install -m 755 lab /usr/local/bin/lab
sudo install -m 644 lab-completion.bash /usr/share/bash-completion/completions/lab
```

## Usage

```bash
lab start [service]        # Start service(s)
lab stop [service]         # Stop service(s)
lab restart [service]      # Restart service(s)
lab logs [service]         # Show logs
lab status                 # Show running containers
lab update [service]       # Update service(s)
lab backup [service]       # Backup data
```

## Customization

```bash
lab add [service] [path]   # Add a new service
lab remove [service]       # Remove a service
lab list                   # List all available services
lab config                 # Show configuration file
```

## Requirements

- Docker & Docker Compose
- Bash

## Mirrors

I provide couple of mirrors:

- [git.984893.xyz (MAIN MIRROR)](https://git.984893.xyz/alex/lab)
- [GitHub](https://github.com/Iced-Coded/lab)
