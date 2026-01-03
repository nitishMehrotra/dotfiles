#!/usr/bin/env zsh
# Useful ZSH Functions for Development
# Source this file from .zshrc: source ~/dotfiles/zsh/functions.zsh

# ------------------------------------------------------------------------------
# Directory & Navigation Functions
# ------------------------------------------------------------------------------

# mkcd - Create a directory and cd into it
# Usage: mkcd my-new-directory
mkcd() {
  if [ -z "$1" ]; then
    echo "Usage: mkcd <directory>"
    return 1
  fi
  mkdir -p "$1" && cd "$1"
}

# up - Go up N directories
# Usage: up 3
up() {
  local levels=${1:-1}
  local path=""
  for ((i=1; i<=levels; i++)); do
    path="../$path"
  done
  cd "$path" || return
}

# ------------------------------------------------------------------------------
# Archive & Extraction Functions
# ------------------------------------------------------------------------------

# extract - Extract any type of archive
# Usage: extract archive.tar.gz
extract() {
  if [ -z "$1" ]; then
    echo "Usage: extract <archive>"
    return 1
  fi

  if [ ! -f "$1" ]; then
    echo "Error: '$1' is not a valid file"
    return 1
  fi

  case "$1" in
    *.tar.bz2)   tar xjf "$1"     ;;
    *.tar.gz)    tar xzf "$1"     ;;
    *.bz2)       bunzip2 "$1"     ;;
    *.rar)       unrar x "$1"     ;;
    *.gz)        gunzip "$1"      ;;
    *.tar)       tar xf "$1"      ;;
    *.tbz2)      tar xjf "$1"     ;;
    *.tgz)       tar xzf "$1"     ;;
    *.zip)       unzip "$1"       ;;
    *.Z)         uncompress "$1"  ;;
    *.7z)        7z x "$1"        ;;
    *.xz)        unxz "$1"        ;;
    *.tar.xz)    tar xf "$1"      ;;
    *)           echo "Error: '$1' cannot be extracted via extract()" ;;
  esac
}

# ------------------------------------------------------------------------------
# Git Functions
# ------------------------------------------------------------------------------

# qc - Quick git commit (add all and commit with message)
# Usage: qc "commit message"
qc() {
  if [ -z "$1" ]; then
    echo "Usage: qc \"commit message\""
    return 1
  fi
  git add . && git commit -m "$1"
}

# gac - Git add all, commit, and push
# Usage: gac "commit message"
gac() {
  if [ -z "$1" ]; then
    echo "Usage: gac \"commit message\""
    return 1
  fi
  git add . && git commit -m "$1" && git push
}

# gcb - Git create and checkout new branch
# Usage: gcb feature/new-feature
gcb() {
  if [ -z "$1" ]; then
    echo "Usage: gcb <branch-name>"
    return 1
  fi
  git checkout -b "$1"
}

# gundo - Undo last git commit (keep changes)
# Usage: gundo
gundo() {
  git reset --soft HEAD~1
}

# gclean - Delete all local branches except main/master/dev
# Usage: gclean
gclean() {
  git branch | grep -v "main\|master\|dev" | xargs git branch -D
}

# ------------------------------------------------------------------------------
# Process & Port Management
# ------------------------------------------------------------------------------

# killport - Kill process running on specific port
# Usage: killport 3000
killport() {
  if [ -z "$1" ]; then
    echo "Usage: killport <port>"
    return 1
  fi

  local pid=$(lsof -ti:"$1")
  if [ -n "$pid" ]; then
    echo "Killing process $pid on port $1"
    kill -9 "$pid"
  else
    echo "No process found on port $1"
  fi
}

# psgrep - Search for process by name
# Usage: psgrep node
psgrep() {
  if [ -z "$1" ]; then
    echo "Usage: psgrep <process-name>"
    return 1
  fi
  ps aux | grep -i "$1" | grep -v grep
}

# ------------------------------------------------------------------------------
# File Management Functions
# ------------------------------------------------------------------------------

# backup - Create timestamped backup of file or directory
# Usage: backup myfile.txt
backup() {
  if [ -z "$1" ]; then
    echo "Usage: backup <file-or-directory>"
    return 1
  fi

  if [ ! -e "$1" ]; then
    echo "Error: '$1' does not exist"
    return 1
  fi

  local timestamp=$(date +%Y%m%d_%H%M%S)
  local backup_name="${1}.backup_${timestamp}"

  cp -r "$1" "$backup_name"
  echo "Backup created: $backup_name"
}

# fsize - Get file size in human readable format
# Usage: fsize myfile.txt
fsize() {
  if [ -z "$1" ]; then
    echo "Usage: fsize <file>"
    return 1
  fi
  du -sh "$1"
}

# ------------------------------------------------------------------------------
# Network & Web Functions
# ------------------------------------------------------------------------------

# weather - Get weather for location (using wttr.in)
# Usage: weather london
# Usage: weather (uses IP-based location)
weather() {
  local location="${1:-}"
  curl -s "wttr.in/${location}?format=v2"
}

# myip - Show external IP address
# Usage: myip
myip() {
  curl -s ifconfig.me
  echo ""
}

# localip - Show local IP address
# Usage: localip
localip() {
  ipconfig getifaddr en0 || ipconfig getifaddr en1
}

# ports - Show listening ports
# Usage: ports
ports() {
  lsof -iTCP -sTCP:LISTEN -n -P
}

# headers - Get HTTP headers for URL
# Usage: headers https://example.com
headers() {
  if [ -z "$1" ]; then
    echo "Usage: headers <url>"
    return 1
  fi
  curl -I "$1"
}

# ------------------------------------------------------------------------------
# Development Environment Functions
# ------------------------------------------------------------------------------

# serve - Start simple HTTP server (Python)
# Usage: serve [port] (default: 8000)
serve() {
  local port="${1:-8000}"
  echo "Starting HTTP server on port $port..."
  python3 -m http.server "$port"
}

# jsonf - Format JSON from file or stdin
# Usage: jsonf file.json
# Usage: echo '{"a":1}' | jsonf
jsonf() {
  if [ -n "$1" ]; then
    python3 -m json.tool "$1"
  else
    python3 -m json.tool
  fi
}

# urlencode - URL encode a string
# Usage: urlencode "hello world"
urlencode() {
  if [ -z "$1" ]; then
    echo "Usage: urlencode <string>"
    return 1
  fi
  python3 -c "import urllib.parse; print(urllib.parse.quote('$1'))"
}

# urldecode - URL decode a string
# Usage: urldecode "hello%20world"
urldecode() {
  if [ -z "$1" ]; then
    echo "Usage: urldecode <string>"
    return 1
  fi
  python3 -c "import urllib.parse; print(urllib.parse.unquote('$1'))"
}

# ------------------------------------------------------------------------------
# Search & Find Functions
# ------------------------------------------------------------------------------

# ff - Find file by name (case-insensitive)
# Usage: ff filename
ff() {
  if [ -z "$1" ]; then
    echo "Usage: ff <filename>"
    return 1
  fi
  find . -iname "*$1*"
}

# fd - Find directory by name (case-insensitive)
# Usage: fd dirname
fd() {
  if [ -z "$1" ]; then
    echo "Usage: fd <dirname>"
    return 1
  fi
  find . -type d -iname "*$1*"
}

# ------------------------------------------------------------------------------
# System & Utility Functions
# ------------------------------------------------------------------------------

# calc - Quick calculator
# Usage: calc 2+2
calc() {
  if [ -z "$1" ]; then
    echo "Usage: calc <expression>"
    return 1
  fi
  python3 -c "print($*)"
}

# path - Pretty print PATH variable
# Usage: path
path() {
  echo "$PATH" | tr ':' '\n'
}

# reload - Reload zsh configuration
# Usage: reload
reload() {
  source ~/.zshrc
  echo "ZSH configuration reloaded"
}

# mktouch - Create file with parent directories
# Usage: mktouch path/to/file.txt
mktouch() {
  if [ -z "$1" ]; then
    echo "Usage: mktouch <file-path>"
    return 1
  fi
  mkdir -p "$(dirname "$1")" && touch "$1"
}

# cleanup - Remove common temp files and caches
# Usage: cleanup
cleanup() {
  echo "Cleaning up temporary files..."
  find . -type f -name '.DS_Store' -delete
  find . -type f -name 'Thumbs.db' -delete
  find . -type d -name '__pycache__' -exec rm -rf {} + 2>/dev/null
  find . -type d -name '.pytest_cache' -exec rm -rf {} + 2>/dev/null
  find . -type d -name 'node_modules/.cache' -exec rm -rf {} + 2>/dev/null
  echo "Cleanup complete"
}

# dirsize - Show directory sizes sorted
# Usage: dirsize [directory]
dirsize() {
  local target="${1:-.}"
  du -sh "$target"/* 2>/dev/null | sort -h
}

# ------------------------------------------------------------------------------
# Docker Helper Functions
# ------------------------------------------------------------------------------

# dps - Docker PS with better formatting
# Usage: dps
dps() {
  docker ps --format "table {{.ID}}\t{{.Image}}\t{{.Status}}\t{{.Names}}"
}

# dclean - Clean up docker containers and images
# Usage: dclean
dclean() {
  echo "Removing stopped containers..."
  docker container prune -f
  echo "Removing dangling images..."
  docker image prune -f
  echo "Docker cleanup complete"
}

# dsh - Docker shell into running container
# Usage: dsh container-name
dsh() {
  if [ -z "$1" ]; then
    echo "Usage: dsh <container-name-or-id>"
    return 1
  fi
  docker exec -it "$1" /bin/sh -c "[ -e /bin/bash ] && /bin/bash || /bin/sh"
}

# ------------------------------------------------------------------------------
# Node/NPM Functions
# ------------------------------------------------------------------------------

# npmg - List globally installed npm packages
# Usage: npmg
npmg() {
  npm list -g --depth=0
}

# nrm - Remove node_modules recursively
# Usage: nrm
nrm() {
  echo "Finding and removing node_modules directories..."
  find . -name "node_modules" -type d -prune -exec rm -rf '{}' +
  echo "Done"
}

# ------------------------------------------------------------------------------
# Misc Productivity Functions
# ------------------------------------------------------------------------------

# notes - Quick notes function
# Usage: notes "my note"
# Usage: notes (view all notes)
notes() {
  local notes_file="$HOME/.notes.txt"

  if [ -z "$1" ]; then
    if [ -f "$notes_file" ]; then
      cat "$notes_file"
    else
      echo "No notes found"
    fi
  else
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $*" >> "$notes_file"
    echo "Note added"
  fi
}

# hist - Search command history
# Usage: hist git
hist() {
  if [ -z "$1" ]; then
    history
  else
    history | grep "$1"
  fi
}

# qr - Generate QR code for text or URL (using qrencode)
# Usage: qr "https://example.com"
qr() {
  if [ -z "$1" ]; then
    echo "Usage: qr <text-or-url>"
    return 1
  fi

  if command -v qrencode &> /dev/null; then
    echo "$1" | qrencode -t UTF8
  else
    echo "Error: qrencode not installed. Install with: brew install qrencode"
  fi
}

# cpwd - Copy current directory path to clipboard
# Usage: cpwd
cpwd() {
  pwd | tr -d '\n' | pbcopy
  echo "Current directory copied to clipboard: $(pwd)"
}
