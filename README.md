# Aurora Update Widget

A small KDE Plasma panel widget that shows the current [Aurora](https://getaurora.dev) image version and a status indicator:

- 🟢 — system is up to date
- 🔴 — an update has been downloaded and is waiting to be applied on next reboot

Example:
<img width="233" height="55" alt="image" src="https://github.com/user-attachments/assets/529f0872-7ff6-45ad-8dd6-971abe6405ec" />

> Works on any rpm-ostree / bootc based distro (Bluefin, Bazzite, Kinoite, Silverblue, etc.)

## Requirements

- [Aurora](https://getaurora.dev) or another rpm-ostree based distro
- KDE Plasma 6
- [Command Output widget](https://store.kde.org/p/2136636/)
- `jq` (pre-installed on Aurora DX; otherwise run `rpm-ostree install jq`)

## Setup

### 1. Install the Command Output widget

Right-click the panel → **Add or Manage Widgets** → **Get New Widgets** → **Download New Plasma Widgets** → search for **Command Output** and install it.

### 2. Install the script

```bash
mkdir -p ~/.local/bin
curl -o ~/.local/bin/ostree-panel.sh https://raw.githubusercontent.com/rodbv/aurora-update-widget/main/ostree-panel.sh
chmod +x ~/.local/bin/ostree-panel.sh
```

### 3. Configure the widget

1. Add the **Command Output** widget to your panel
2. Right-click it → **Configure**
3. Set the command to the full path: `/home/YOUR_USERNAME/.local/bin/ostree-panel.sh`
4. Set the refresh interval to `3600` seconds — the version only changes after a reboot, so once an hour is plenty

## How it works

Aurora downloads updates silently in the background. When a new image is ready, it is "staged" — downloaded but not yet applied. The script detects this state and switches the indicator to 🔴 so you know a reboot will apply the update.

```bash
s=$(rpm-ostree status --json)
version=$(echo "$s" | jq -r '.deployments[] | select(.booted) | .version')
staged=$(echo "$s" | jq -r '.deployments[] | select(.staged) | .version // empty')
dot="${staged:+🔴}"
echo "${version} ${dot:-🟢}"
```
