# 🌑 Dotfiles

- [Neovim](https://github.com/Everduin94/dotfiles/tree/main/all/nvim/.config/nvim)
- [Wezterm](https://github.com/Everduin94/dotfiles/tree/main/all/wezterm/.config/wezterm)
- Ghostty (`all/ghostty/.config/ghostty/config.ghostty`)
- Hunk (`all/hunk/.config/hunk/config.toml`)
- Posting API client + Unix-socket proxy helper (`all/posting`)
- Hex corrections (`mac/hex/.local/share/hex/dictation-processing.json`)
- Zsh + Zap ([mac](https://github.com/Everduin94/dotfiles/tree/main/mac/zsh/.config/zsh), [arch](https://github.com/Everduin94/dotfiles/tree/main/arch/zsh/.config/zsh))
- [Starship](https://github.com/Everduin94/dotfiles/tree/main/all/starship/.config/starship)
- Arch + AwesomeWM `Home`
- MacOS `Work / Mobile`

> [!NOTE]
> This repository is managed by GNU Stow. Install packages from the OS-level folders `all`, `mac`, `arch` and `omarchy`.

## 📦 Installation

Stow only the packages you want.

```sh
# In your $HOME directory
git clone https://github.com/Everduin94/dotfiles.git
brew install stow

cd ~/dotfiles/all
stow -t ~ git nvim starship wezterm ghostty hunk posting

cd ~/dotfiles/mac
stow -t ~ hex karabiner raycast zsh yabai skhd sketchybar
```

On Linux / Arch, stow from `~/dotfiles/arch` for OS-specific packages.

The curated macOS bootstrap flow lives under `install/`:
- `install/Brewfile.macos-dotfiles`
- `install/AGENT_INSTALL.md`

## ⚙️ Configuration

Some configuration will still be required depending on what you stowed.

- Update `all/git/.gitconfig` with your name / email.
- Update the `projects` file if you use the project picker.
- If you use Raycast, replace `mac/raycast/.config/raycast/config.rayconfig` with your own export before importing it.
- Hex 3+ stores corrections inside `~/Library/Application Support/hex/settings.json` (2.x used `voice-control`, which 3.0 ignores). Quit Hex, then use `install/hex-save.sh` to update the tracked snapshot or `install/hex-import.sh` to restore it without replacing unrelated settings.
- Hex's transform config (`mac/hex/.config/hex/hex.config.ts`) is copied, not stowed, because Hex refuses a symlinked config; run `install/hex-config.sh` after editing it, then approve its exec permission in Hex's Output pane. "Send to Pi" routes a dictation whose first word is "execute" to `~/.pi/agent/pi-dictate.sock`.

## 🖥️ Start from Zero (Mac)

```sh
# Install Brew
cd ~
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# Clone repo
git clone https://github.com/Everduin94/dotfiles.git
cd ~/dotfiles

# Install stow + curated dependencies
brew install stow
brew bundle --file=install/Brewfile.macos-dotfiles

# Stow desired packages
cd ~/dotfiles/all
stow -t ~ git nvim starship wezterm ghostty hunk posting

cd ~/dotfiles/mac
stow -t ~ hex karabiner raycast zsh yabai skhd sketchybar

# Authenticate GitHub
gh auth login
gh auth setup-git

# Install shell / tooling
./install/install-node.sh
./install/install-pi-agent.sh
./install/install-npm-globals.sh
./install/install-local-clis.sh # links ~/dev/better-prompts (better-prompts, bprompts)

# Optional
./install/install-browsers.sh
./install/install-iosevka-font.sh
./install/macos-adjustments.sh
./install/raycast-import.sh
./install/hex-import.sh # after completing Hex setup and quitting Hex
```

**Hex upgrade from 2.x**
- Hex 3 is a new app (bundle `anomaly.hex`) and starts fresh: it ignores `~/Library/Application Support/voice-control`.
- Re-grant Microphone, Accessibility, and (if used) Screen & System Audio Recording, and turn Launch at login back on.
- Finish setup so `~/Library/Application Support/hex/settings.json` exists, quit Hex, then run `./install/hex-import.sh` to restore tracked corrections.

**Manual Improvements**
- Increase key repeat: System > Keyboard: Max both settings
- Turn off spotlight shortcuts: System Settings > Spotlight > Shortcuts
- Hide toolbar: System Settings > Desktop & Dock > Automatically hide and show the Dock

**Posting Unix-socket setup**
- Start the optional proxy with `posting-socket-proxy /path/to/api.sock`.
- In Posting, send requests to `http://127.0.0.1:5180`.
- Override the port with `-p PORT` or `POSTING_SOCKET_PORT`; stop the proxy with Ctrl-C.

**yabai/skhd setup**
- Grant Accessibility access to both `yabai` and `skhd`, then restart both services.
- Create the desired number of macOS Spaces manually.
- In Desktop & Dock: enable separate Spaces per display, disable automatic Space rearrangement, show desktop items, and set wallpaper clicks to reveal the desktop only in Stage Manager.
- On macOS 27, follow [`install/YABAI_MACOS27.md`](install/YABAI_MACOS27.md). It installs the pinned, reviewed SIP-enabled Space-switching fix from [yabai #2822](https://github.com/asmvik/yabai/issues/2822) and documents verification and rollback.

**SketchyBar setup**
- Start it with `brew services start sketchybar`.
- SketchyBar requires **Displays have separate Spaces**.
- Keep the native menu bar visible until the SketchyBar status items are sufficient.

## 🖥️ Arch Setup

Stow from `all/` and `arch/`.
Install distro-specific dependencies with your package manager as needed.
