# 📚 Linux, Bash & Vim Documentation & Reference Guide

> **Core Habit:** Always verify commands against official documentation and real tests in your terminal instead of guessing or relying blindly on memory.

---

## 1. Built-In Terminal Manuals (Instant & Offline)

Your Linux machine already has official manuals built in—no internet needed.

| Command | What it shows | Examples to try |
| :--- | :--- | :--- |
| **`help`** | Lists all built-in Bash keywords | `help` |
| **`help <keyword>`** | Syntax & flags for a Bash built-in | `help test`, `help read`, `help if`, `help for`, `help while` |
| **`man <command>`** | Full official manual for any Linux command | `man chmod`, `man mkdir`, `man ls`, `man date`, `man bash` |
| **`which <tool>`** | Shows the exact file path of an installed CLI tool | `which bash`, `which vim`, `which git` |
| **`vimtutor`** | Built-in interactive 20-minute Vim practice lesson | `vimtutor` |

### How to Navigate Inside `man` Pages
* **Spacebar** / **Down arrow** → Scroll down
* **`/word`** + **Enter** → Search for `word` (press **`n`** for next match, **`N`** for previous)
* **`q`** → **Quit** and return to your shell

---

## 2. Trusted Free Online References

| Resource | URL | Best Used For |
| :--- | :--- | :--- |
| **Devhints Bash Cheatsheet** | `https://devhints.io/bash` | Fast one-page visual lookup for loops, `if`, variables, and string syntax |
| **Wooledge BashGuide** | `https://mywiki.wooledge.org/BashGuide` | Learning *safe*, bug-free Bash (quoting, `"$@"`, and why common traps happen) |
| **GNU Bash Reference Manual** | `https://www.gnu.org/software/bash/manual/` | The complete, official source of truth for Bash |
| **Vim Cheat Sheet** | `https://vim.rtorr.com/` | Quick lookup of Vim shortcuts by category |

---

## 3. Automated Code Reviewer: **ShellCheck**

**ShellCheck** scans `.sh` scripts and warns you about common Bash bugs (missing `"$quotes"`, `[ ... ]` spacing errors, `$*` vs `"$@"`, unused variables) and explains **why** each warning matters.

### Three Ways to Use It
1. **In your browser:** Paste any script at `https://www.shellcheck.net`
2. **In your terminal (Ubuntu / Xubuntu):**
   ```bash
   sudo apt update && sudo apt install -y shellcheck
   shellcheck my_script.sh
   ```
3. **Inside VS Code:** Open Extensions (`Ctrl + Shift + X`), search **`ShellCheck`** (by Timon Wong), and install it for live underlines while you type.



## 4. Quick Routine: *"I Forgot How to Write Something — What Do I Do?"*

Follow this order before asking AI:
1. **Is it a Bash keyword (`if`, `test`, `read`, `for`)?** → Run `help <keyword>` (e.g. `help test`).
2. **Is it a Linux command (`chmod`, `mkdir`, `grep`)?** → Run `man <command>` and search with `/`.
3. **Need a quick syntax example?** → Check `devhints.io/bash`.
4. **Script acting weird?** → Run `shellcheck your_script.sh` and read every warning.