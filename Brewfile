# Everything this setup installs. Lines inside "if OS.mac?" are skipped on Linux.

tap "auth0/auth0-cli"
tap "hashicorp/tap"

# Shell and basics
brew "git"
brew "gh"
brew "ripgrep"
brew "tmux"
brew "wget"
brew "zsh"

# Development
brew "awscli"
brew "cloudflared"
brew "docker"
brew "mkcert"
brew "node"
brew "node@24"
brew "poppler"
brew "postgresql@17", restart_service: :changed, link: true
brew "python@3.12"
brew "redis"
brew "auth0/auth0-cli/auth0", trusted: true
brew "hashicorp/tap/terraform", trusted: true

# Security and networking
brew "aircrack-ng"
brew "bettercap"
brew "crunch"
brew "ffuf"
brew "hashcat"
brew "jadx"
brew "john"
brew "nikto"
brew "nmap"
brew "sqlmap"
brew "tcpdump"
brew "wireshark"

if OS.mac?
  # Mac-only tools
  brew "mas"
  brew "xcodegen"
  brew "xcodes"

  # Apps
  cask "chatgpt"
  cask "claude"
  cask "codex"
  cask "discord"
  cask "docker-desktop"
  cask "dolphin"
  cask "epic-games"
  cask "figma"
  cask "font-meslo-lg-nerd-font"
  cask "gcloud-cli"
  cask "google-chrome"
  cask "notion"
  cask "obsidian"
  cask "postman"
  cask "protonvpn"
  cask "spotify"
  cask "steam"
  cask "visual-studio-code"
  cask "whatsapp"

  # Metasploit left Homebrew in September 2026: get it from metasploit.com

  # App Store (sign in to the App Store first)
  mas "Developer", id: 640199958
  mas "GarageBand", id: 682658836
  mas "iMovie", id: 408981434
  mas "Keynote", id: 409183694
  mas "Numbers", id: 409203825
  mas "Pages", id: 409201541
  mas "TestFlight", id: 899247664
  mas "Xcode", id: 497799835

  # VS Code extensions
  vscode "4ops.terraform"
  vscode "anthropic.claude-code"
  vscode "hashicorp.terraform"
  vscode "llvm-vs-code-extensions.lldb-dap"
  vscode "ms-python.debugpy"
  vscode "ms-python.python"
  vscode "ms-python.vscode-pylance"
  vscode "ms-python.vscode-python-envs"
  vscode "ms-toolsai.jupyter"
  vscode "ms-toolsai.jupyter-keymap"
  vscode "ms-toolsai.jupyter-renderers"
  vscode "ms-toolsai.vscode-jupyter-cell-tags"
  vscode "ms-toolsai.vscode-jupyter-slideshow"
  vscode "ms-vscode.live-server"
  vscode "openai.chatgpt"
  vscode "openai.codex-audio"
  vscode "ritwickdey.liveserver"
  vscode "swiftlang.swift-vscode"
  vscode "tomashubelbauer.email-viewer"
  vscode "utiltools.sqlite-viewer-utiltools"
end
