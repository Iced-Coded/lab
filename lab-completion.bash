#!/bin/bash

_lab_completion() {
  local cur prev opts services
  COMPREPLY=()
  cur="${COMP_WORDS[COMP_CWORD]}"
  prev="${COMP_WORDS[COMP_CWORD-1]}"

  opts="start stop restart logs status update backup add remove list config"

  if [ -f "$HOME/.labrc" ]; then
    services=$(grep -v '^#' "$HOME/.labrc" | grep -v '^BACKUP-DIR' | cut -d'=' -f1)
  fi

  case "" in
    lab)
      COMPREPLY=( $(compgen -W "all ${services}" -- ${cur}) )
      return 0
      ;;
    start|stop|restart|logs|update|backup|remove)
      COMPREPLY=( $(compgen -W "all ${services}" -- ${cur}) )
      return 0
      ;;
    add)
      return 0
      ;;
    *)
      if [ "${COMP_WORDS[1]}" = "add" ] && [ ${COMP_CWORD} -eq 3 ]; then
        COMREPLY=( $(compgen -d -- ${cur}) )
        return 0
      fi
      ;;
  esac
}


complete -F _lab_completion lab
