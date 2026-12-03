# ansible

openSUSE Tumbleweed setup for desktop, laptop, and VMs.

## Layout

| Path                          | Purpose                                                               |
| ----------------------------- | --------------------------------------------------------------------- |
| `inventory.yml`               | Hosts: `desktop`, `laptop` (group `workstations`), `vm` (group `vms`) |
| `group_vars/all.yml`          | Every machine: shared repos, packages, settings                       |
| `group_vars/workstations.yml` | Desktop + laptop: extra apps, flatpaks, codecs switch                 |
| `group_vars/vms.yml`          | VMs: extra apps, keyd off                                             |
| `host_vars/<host>.yml`        | One-machine overrides (optional)                                      |
| `roles/`                      | `repos`, `packages`, `codecs`, `flatpaks`, `system`, `user`           |

Add or remove an app: edit the list in `group_vars`. Roles stay unchanged.

## Manual steps not yet automated

- `mega-login` (session saved in `~/.megaCmd/session`)
- Claude in distrobox
- keyd mouse ID on each new machine: `sudo keyd monitor`, then set `system_keyd_mouse_ids` in `host_vars/<host>.yml`

# New System Install

Installing a new system with **Ansible**.

In a TTY, if the font is too small, use `sudo setfont -d` to double it.

## Install Prerequisites

Need *megatools* and *ansible*

*Megatools* is used because it's in the openSUSE repos whereas *megaCmd* is not. *Megatools* can get the job done, even if it's not pretty.

```sh
sudo zypper in megatools ansible
```

## Download Ansible Files

Download the ansible files from mega.

**Download ansible files**



## Run the Playbook

Change `desktop` to whatever type of system it is, `desktop`, `laptop`, or `vm`.

```sh
cd ./ansible
ansible-playbook desktop.yml --check   # dry run
ansible-playbook desktop.yml
```

## Run One Part Only

```sh
ansible-playbook desktop.yml --tags flatpaks
ansible-playbook desktop.yml --tags codecs
```
