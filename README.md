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
| `coding` | Jump to your coding directory (configurable, see below) |
| `config` | Open the workspace commands folder in VS Code |
| `cp` | Copy files, like Unix cp |
| `cpyf` | Create a new Python file from a template |
| `dcode` | Open the current directory in VS Code |
| `diff` | Compare two files line by line (GNU diff) |
| `gfind` | Find files by name/size/time (GNU find) |
| `grep` | Search text with GNU grep; falls back to findstr |
| `head` | Show the first lines of a file |
| `less` | Page through a file or piped output |
| `ll` | Detailed listing with sizes/dates and hidden files |
| `ls` | List files in bare format, like Unix ls |
| `mkcd` | Make a directory and cd into it |
| `msql` | Start/stop the local MySQL80 service |
| `mv` | Move or rename files, like Unix mv |
| `nano` | Simple terminal text editor |
| `open` | Open a file/folder in its default app (`open` = current folder) |
| `pwd` | Print the current working directory |
| `rm` | Delete files, like Unix rm |
| `sed` | Stream editor for find/replace and transforms |
| `awk` | Field-based text processing |
| `starwars` | Watch ASCII Star Wars over telnet |
| `tail` | Show the last lines of a file |
| `touch` | Create a file or update its timestamp |
| `up` | Go up one or more directory levels (`up 3`) |
| `vim` | Vim terminal text editor |
| `wc` | Count lines, words and bytes |
| `which` | Locate a command on PATH, like Unix which |

The Unix tools (`cat`, `grep`, `head`, `tail`, `less`, `sed`, `awk`, `wc`, `diff`, `gfind`,
`nano`, `vim`) reuse the real GNU binaries bundled with **Git** (`...\Git\usr\bin`), so you get
proper Unix behavior. They resolve Git automatically; `init -f` ensures Git is installed.

> GNU find is named **`gfind`** on purpose — Windows already has its own `find.exe` (a
> different tool) that would otherwise win on PATH. Use `gfind . -name "*.py"`.

### Configuring `coding`
`coding` jumps to `D:\Coding` by default. Point it anywhere with an environment variable:

```cmd
setx CODING_DIR "E:\dev"    &:: then open a new terminal
```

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
package list.

It also **scans everything for secrets and personal data** before writing — tokens
(GitHub/AWS/Slack/`sk-`/private keys), `password`/`secret`/`token` assignments, email
addresses, and your own git name/email/username. If anything matches, `capture` prints the
hits and refuses to write. Review them, and if it's a false positive, override with:

```cmd
capture -force
```

## Repo layout

```
init.bat              entrypoint (light / full)
capture.bat           refresh config\ from this PC
scripts\              PowerShell that does the work (common/light/full/capture)
commands\             the commands deployed to C:\Documents\workspace_bin
config\               golden-master program config (impersonal only)
```
