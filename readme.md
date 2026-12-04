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

Need *ansible* and *git*.

`git` is used because it's easier than using `wget` for the file. It's simple, easy-to-remember command. Whereas `wget` is pointing to `https://github.com/HuckleHubbing/ansible/archive/master.tar.gz`.

```sh
sudo zypper in ansible git
```

## Download Ansible Files

Download the ansible files from the public github repository.

```sh
mkdir ansible
cd ansible
git clone https://github.com/HuckleHubbing/ansible ./
```

## Run the Playbook

Change `desktop` to whatever type of system it is, `desktop`, `laptop`, or `vm`.

```sh
ansible-playbook desktop.yml --check   # dry run
ansible-playbook desktop.yml
```

## Run One Part Only

```sh
ansible-playbook desktop.yml --tags flatpaks
ansible-playbook desktop.yml --tags codecs
```

## Overwriting Changes

Overwriting can be done by adding the `-e user_config_overwrite=true` option. This is to add in a change made to the ansible playbook since installing and configuring, or to revert the system back to the ansible baseline.

**What `user_config_overwrite=true` affects:** it re-pushes every app config from the repo: COSMIC, Thunar, fish, zed, LibreOffice, and the rest. Any changes made on the system inside those apps get replaced with the repo copy. If you've customized something on the system that conflicts with something in the repo, either copy it into the repo first, or skip the switch and set the font in COSMIC Settings by hand.
