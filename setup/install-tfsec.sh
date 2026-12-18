#!/bin/sh
set -u

abort()
{
  printf "%s\n" "$@" >&2
#   exit 1
}

if [ -z "${BASH_VERSION:-}" ]
then
  abort "Bash is required to interpret this script."
fi

# Check for file that prevents Homebrew installation
if [[ -f "/etc/homebrew/brew.no_install" ]]
then
  BREW_NO_INSTALL="$(cat "/etc/homebrew/brew.no_install" 2>/dev/null)"
  if [[ -n "${BREW_NO_INSTALL}" ]]
  then
    abort "Homebrew cannot be installed because ${BREW_NO_INSTALL}."
  else
    abort "Homebrew cannot be installed because /etc/homebrew/brew.no_install exists!"
  fi
fi

if [[ ! -d "/home/linuxbrew/.linuxbrew" ]]; then NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"; fi && echo 'eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"' >> ~/.bashrc && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"

brew install tfsec

# 4. Install Trivy and tfsec if missing
for tool in trivy tfsec; do
  if ! command -v "$tool" &>/dev/null; then
    echo "$tool not found. Installing via Homebrew..."
    brew install "$tool"
  else
    echo "$tool is already installed: $("$tool" --version | head -n 1)"
  fi
done