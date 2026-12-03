# Claude on Distrobox

1. Install `distrobox`
2. Create the container

```sh
distrobox create --name claude --image ubuntu:24.04 --additional-flags "--group-add keep-groups"
distrobox enter claude
```

`keep-groups` passes your host groups into the container. Only Cowork needs it, because Cowork uses `/dev/kvm`.

3. Install Claude

```bash
sudo apt update && sudo apt install -y curl gnupg
sudo curl -fsSLo /usr/share/keyrings/claude-desktop-archive-keyring.asc https://downloads.claude.ai/claude-desktop/key.asc
gpg --show-keys /usr/share/keyrings/claude-desktop-archive-keyring.asc
```

Check the fingerprint before you continue. It must be `31DDDE24DDFAB679F42D7BD2BAA929FF1A7ECACE`.

```bash
echo "deb [arch=amd64,arm64 signed-by=/usr/share/keyrings/claude-desktop-archive-keyring.asc] https://downloads.claude.ai/claude-desktop/apt/stable stable main" | sudo tee /etc/apt/sources.list.d/claude-desktop.list
sudo apt update && sudo apt install -y claude-desktop
distrobox-export --app claude
```

The last command adds Claude to your COSMIC launcher. Sign in with your claude.ai account.

4. Icon

This was already working last time I installed it. I think because the distrobox was Ubuntu and there's an Ubuntu-specific deb for Claude.

Set the .desktop file to include these two lines:

```
Icon=claude-desktop
StartupWMClass=com.anthropic.Claude
```

4. Updates

The app does not update itself. From the host:

```sh
distrobox upgrade claude
```
