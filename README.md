# workspace_setup

Clone this repo on any Windows PC, run `init` inside it, and get my ideal
workspace: a clean set of custom + Linux-like terminal commands on PATH, and
(optionally) my core programs installed and configured the way I like them.

> **This repo is public.** No personal data lives here — no name, email,
> passwords, or tokens. Those are set up manually (see [Manual setup](#manual-setup)),
> and `init` prints the exact commands for you at the end.

## Quick start

```cmd
git clone https://github.com/Noam-Katzir/workspace_setup.git
cd workspace_setup
init -l      &:: light: commands only
init -f      &:: full:  commands + programs
```

`init` is a batch file, so run it from **cmd** inside the repo (in PowerShell use `.\init.bat`).
After it runs, open a new terminal (or keep the current one) and type `cmds` to see everything.

## What `init` does

### `init -l` / `init -light`
1. Copies every command from [`commands/`](commands) to `C:\Documents\workspace_bin`.
2. Adds that folder to your **user PATH** (idempotent — safe to re-run).
3. **Trusts** the files (`Unblock-File`, so nothing is blocked as downloaded).
4. Prints the [manual setup](#manual-setup) reminder.

Result: `ls`, `grep`, `pwd`, `cmds`, … work in every new terminal.

### `init -f` / `init -full`
Everything in light init, then for **Git, Python, Node.js, and VS Code**:
- **Detects** whether it's installed.
- If missing, asks before installing it via `winget`.
- **Applies** the stored config from [`config/`](config) (see below).

Managed programs and their winget IDs:

| Program | winget id | Config applied |
|---------|-----------|----------------|
| Git | `Git.Git` | impersonal settings from `config/git/gitconfig.safe` |
| Python | `Python.Python.3.13` | `config/python/pip.ini` if present |
| Node.js | `OpenJS.NodeJS` | global packages from `config/node/npm-globals.txt` |
| VS Code | `Microsoft.VisualStudioCode` | `settings.json`, `keybindings.json`, extensions list |

`init -full` **only applies** config — it never changes what's in the repo. The repo is
the golden master, captured once from a configured PC (see [capture](#updating-the-config)).

## Commands

Type `cmds` any time to print this list (it's generated from the files themselves).

| Command | Description |
|---------|-------------|
| `cat` | Print file contents, like Unix cat |
| `clear` | Clear the terminal screen |
| `cmds` | List every workspace command with its description |
| `coding` | Jump to the `D:\Coding` directory |
| `config` | Open the workspace commands folder in VS Code |
| `cp` | Copy files, like Unix cp |
| `cpyf` | Create a new Python file from a template |
| `dcode` | Open the current directory in VS Code |
| `grep` | Search text with GNU grep (from Git); falls back to findstr |
| `head` | Show the first lines of a file |
| `ls` | List files in bare format, like Unix ls |
| `msql` | Start/stop the local MySQL80 service |
| `mv` | Move or rename files, like Unix mv |
| `pwd` | Print the current working directory |
| `rm` | Delete files, like Unix rm |
| `starwars` | Watch ASCII Star Wars over telnet |
| `tail` | Show the last lines of a file |
| `touch` | Create a file or update its timestamp |
| `which` | Locate a command on PATH, like Unix which |

`grep`, `head`, and `tail` reuse the real GNU tools bundled with **Git** (`...\Git\usr\bin`),
so you get proper Unix behavior. They're found automatically as long as Git is installed
(`init -f` ensures it).

## Manual setup

Personal data is never stored in this public repo. After `init`, set these up yourself
(the commands are also printed at the end of every run, and templated in
[`config/personal.example`](config/personal.example)):

```cmd
:: Git identity
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"

:: Tokens / credentials — set as env vars or log in per-tool; never commit them
setx GITHUB_TOKEN "ghp_xxxxxxxx"
gh auth login
```

## Updating the config

The stored config is a snapshot of a configured PC. To refresh it from the machine
you're on:

```cmd
capture -diff    &:: preview what would change, write nothing
capture          &:: write the new snapshot into config\
```

`capture` only records **impersonal** settings: VS Code settings/keybindings/extension
list, Git's non-identity settings (no `user.*`, no `credential.*`), and the global npm
package list. Always review `config\` before committing.

## Repo layout

```
init.bat              entrypoint (light / full)
capture.bat           refresh config\ from this PC
scripts\              PowerShell that does the work (common/light/full/capture)
commands\             the commands deployed to C:\Documents\workspace_bin
config\               golden-master program config (impersonal only)
```
