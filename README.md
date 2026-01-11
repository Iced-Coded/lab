# Lab - HomeLab Manager Script

A simple bash script to manage Docker Compose services in a homelab.

## Installation

```bash
sudo cp lab /usr/local/bin/
sudo chmod +x /usr/local/bin/lab
```

## Usage

```bash
lab start [service]    # Start service(s)
lab stop [service]     # Stop service(s)
lab restart [service]  # Restart service(s)
lab logs [service]     # Show logs
lab status             # Show running containers
lab update [service]   # Update service(s)
lab backup             # Backup data
```

## Customization

Edit the script to add your own services and paths.

## Requirements

- Docker & Docker Compose
- Bash
