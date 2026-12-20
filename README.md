# Nemo - Send as attachemnt

A Nemo context-menu action to send selected files as email attachments via **Betterbird** or **Thunderbird** (Flatpak or native).

<img width="1495" height="611" alt="betterbird_send_as_att" src="https://github.com/user-attachments/assets/a084547a-daab-4212-a60b-9061000ac712" />

## Tested On
- **Linux Mint 27 Cinnamon**
- **Betterbird** (Flatpak)
- **Thunderbird** (system package / native)

## Client Detection & Priority
For the most predictable behavior, having **only one email client installed** is recommended. If multiple clients are present, the script checks in this order:
1. **Flatpak Betterbird** (stages files in `~/.var/app/<app_id>/cache/nemo_attach`)
2. **Flatpak Thunderbird** (any installed Flatpak app ID matching `thunderbird`; stages files in `~/.var/app/<app_id>/cache/nemo_attach`)
3. **Native `betterbird`**
4. **Native `thunderbird`**

If both Flatpak Betterbird and Flatpak Thunderbird are installed, **Betterbird** takes priority. If no Flatpak client is detected, the script falls back to native binaries.

## Cleanup
- For Flatpak clients, staged copies older than 24 hours (`-mtime +0`) are automatically removed when the action runs.

## Installation

### From Release `.zip`
1. Download `betterbird-nemo-send.zip` from the Releases page.
2. Extract it and open the extracted directory in a terminal:
```bash
unzip betterbird-nemo-send.zip
cd betterbird-nemo-send
chmod +x install.sh
./install.sh
nemo -q && nemo &
