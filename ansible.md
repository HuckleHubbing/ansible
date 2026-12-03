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

**Connect to Mega**

There is no real connect. You have to use `-u klk@usa.com` each command. Might have to use `-p` each time, too.

**List Mega contents**

```sh
megatools ls -u klk@usa.com /Root/ansible
```

Find the latest ansible folder. Naming convention is `ansible_bk_YYYYMMDDHHMMSS`. They should be done everyday at 12:03.00pm.

**Download ansible files**

Megatools copies contents of folders, not folders. Regardless of the format. It's not rsync.

```sh
mkdir ansible
megatools copy --download -u klk@usa.com --remote /Root/ansible/ansible_bk_YYYYMMDDHHMMSS --local ./ansible
```

*Important:* Do not put a trailing `/` at the end of the `--remote` path. It will bork everything up.

## Run the ansible playbook

Change `desktop` to whatever type of system it is, `desktop`, `laptop`, or `vm`.

```sh
cd ./ansible
ansible-playbook desktop.yml
```
