# Aurora Update Widget

A small KDE Plasma panel widget that shows the current Aurora (or any rpm-ostree based distro) image version and whether a new update is staged and waiting for a reboot.

- 🟢 — up to date
- 🔴 — update staged, reboot to apply

Example:
<img width="233" height="55" alt="image" src="https://github.com/user-attachments/assets/529f0872-7ff6-45ad-8dd6-971abe6405ec" />


## Requirements

- KDE Plasma 6
- [Command Output widget](https://store.kde.org/p/2136636/) (install via Add Widgets → Get New Widgets → search "Command Output")
- `jq` (included in Aurora DX; install via `rpm-ostree install jq` otherwise)

## Install

```bash
mkdir -p ~/.local/bin
curl -o ~/.local/bin/ostree-panel.sh https://raw.githubusercontent.com/rodbv/aurora-update-widget/main/ostree-panel.sh
chmod +x ~/.local/bin/ostree-panel.sh
```

## Configure the widget

1. Add the **Command Output** widget to your panel
2. Right-click it → **Configure**
3. Set the command to: `~/.local/bin/ostree-panel.sh`
4. Set the refresh interval to `3600` seconds (1 hour is plenty — the version only changes after a reboot)

## How it works

The script calls `rpm-ostree status --json` and checks for a staged deployment. If one exists, the red circle appears — meaning a new image has been downloaded and will be applied on next reboot.

```bash
s=$(rpm-ostree status --json)
version=$(echo "$s" | jq -r '.deployments[] | select(.booted) | .version')
staged=$(echo "$s" | jq -r '.deployments[] | select(.staged) | .version // empty')
dot="${staged:+🔴}"
echo "${version} ${dot:-🟢}"
```
