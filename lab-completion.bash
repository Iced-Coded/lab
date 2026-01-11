#!/bin/bash

_lab_completion() {
  local cur prev opts services config_gile
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"
  config_file="$HOME/.labrc"

  opts="start stop restart logs status update backup add remove list config"

  local cmd="${COMP_WORDS[1]}"

  if [ -f "$config_file" ]; then
    services=$(awk -F'=' '/^[^#]/ && !/^BACKUP_DIR/ {print $1}' "$config_file")
  fi

  case "${COMP_CWORD}" in
    1)
      COMPREPLY=( $(compgen -W "${opts}" -- ${cur}) )
      ;;
    2)
      case "${cmd}" in
        start|stop|restart|logs|update|backup|remove)
          COMPREPLY=( $(compgen -W "all ${services}" -- ${cur}) )
          ;;
        add)
          COMPREPLY=()
          ;;
        *)
          COMPREPLY=()
          ;;
      esac
      ;;
    3)
      if [ "${cmd}" = "add" ]; then
        COMPREPLY=( $(compgen -d -- ${cur}) )
      fi
      ;;
  esac

  return 0
}


complete -F _lab_completion lab
