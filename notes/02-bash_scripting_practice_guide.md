# 🐚 The Zero-to-Confident Bash Scripting Practice Guide

## How to Use This Guide
Do **not** just read this—**type every drill into your terminal**.
Each module has:
1. **The Idea** (in plain English)
2. **The Rules** (what trips people up)
3. **Drills** (start tiny, build up, and break things on purpose so you learn to read errors)
4. **Check Yourself** (if you deleted your file, could you write it again without looking?)

---

## 0. Setup & The 5 Unbreakable Rules

### Quick Mental Map: Terminal vs Shell vs CLI
* **Terminal** = the **window** on your screen (displays text, takes keystrokes).
* **Shell** = the **program** running inside the window (`bash`, `PowerShell`) that reads OS commands.
* **CLI** = the **text-command approach** (typing commands instead of clicking GUI buttons), and casually a CLI tool like `docker` or `git`.

### Your Practice Playground
Every time you want a fresh practice session:
```bash
mkdir -p ~/bash-gym
cd ~/bash-gym
```

### The 5 Unbreakable Rules of Bash
1. **Line 1 is always the shebang:** `#!/bin/bash`
2. **Make scripts executable once:** `chmod u+x my_script.sh` before running `./my_script.sh`
3. **NO spaces around `=`** when setting variables: `name="Nana"` ✅ | `name = "Nana"` ❌
4. **ALWAYS put spaces on BOTH sides inside `[ ... ]`:** `[ -d "$dir" ]` ✅ | `[-d "$dir"]` ❌
5. **ALWAYS wrap variables in double quotes:** `"$name"` and `"$@"` ✅

---

## Module 1: First Script, Shebang & Permissions

### The Idea
Instead of typing the same 10 commands on 10 servers, put them in a `.sh` file and run the file.
* `#!/bin/bash` (`#` sharp + `!` bang = **shebang**) tells Linux: *"Use `/bin/bash` to read this file."*
* New files do **not** have execute (`x`) permission by default.
  * `./script.sh` asks Linux to run the file directly → **needs `x` permission**.
  * `bash script.sh` asks `bash` to read the file → only needs `r` permission.

### Understanding `ls -l` Permissions
Example: `-rwxrw-r--`
* Position 1 (`-` or `d`): `-` = regular file, `d` = directory (folder)
* Next 3 (`rwx`): **u**ser (owner) can Read, Write, eXecute
* Next 3 (`rw-`): **g**roup can Read, Write
* Last 3 (`r--`): **o**thers can Read

Useful `chmod` commands:
* `chmod u+x file.sh` → add execute for **you** (owner)
* `chmod u-x file.sh` → remove execute for **you**

### Hands-On Drills
* **Drill 1.1:** Create `hello.sh` with `#!/bin/bash` and `echo "Hello DevOps!"`. Try running `./hello.sh` *before* running `chmod`. Read `Permission denied`. Check `ls -l`. Fix it with `chmod u+x hello.sh` and run `./hello.sh`.
* **Drill 1.2 (Break it on purpose):** Change line 1 to `#!/biin/bash` (intentional typo) and run `./hello.sh`. Read the `bad interpreter` error, then fix it back.
* **Drill 1.3:** Run `chmod u-x hello.sh`. Try `./hello.sh` (fails), then try `bash hello.sh` (works!). Put `u+x` back.

---

## Module 2: Variables, Quotes, Escaping (`\`) & Command Output

### The Idea
A **variable** is a labelled box storing a value so you can reuse it.

### Syntax Skeleton
```bash
name="Iswat"                    # Set (NO $, NO spaces around =)
echo "Hello $name"              # Read inside double quotes (expands $name)
echo 'Hello $name'              # Single quotes freeze text (prints literally: Hello $name)
echo "She said \"Hi $name\""    # Backslash \ prints a literal " without ending the string
today=$(date)                   # $(...) runs a command and saves its printed output
```

### Hands-On Drills
* **Drill 2.1:** Write `info.sh` that stores your name, `$(pwd)` (current folder), and `$(whoami)` (current user), and prints one sentence using all three.
* **Drill 2.2 (Quotes & `\`):** Write 3 `echo` lines in a script:
  1. Using double quotes `"$USER"`
  2. Using single quotes `'$USER'`
  3. Using escaped quotes `"echo \"Hello $USER\""`
  Run it and compare all 3 outputs!
* **Drill 2.3 (Break it on purpose):**
  1. Try `x = "hi"` (spaces on both sides) → see `x: command not found`.
  2. Try `x= "hi"` (space after `=`) → see `hi: command not found`.
  3. Delete one closing `"` → see `unexpected EOF while looking for matching '"'`.

---

## Module 3: Conditionals — Making Decisions (`if / elif / else / fi`)

### The Idea
Before creating folders, deleting files, or starting apps on a server, **check first** so your script doesn't crash.

### Syntax Skeleton
```bash
if [ condition ]
then
    # runs if condition is true
elif [ other_condition ]
then
    # runs if first was false and this is true
else
    # runs if all above were false
fi
```
*(Every `if` MUST end with `fi`. Every `if` and `elif` MUST have `then`!)*

### Cheat Sheet of Checks (`help test` in terminal shows ALL of them!)
* **Files & Folders:**
  * `[ -d "$path" ]` → Is it a **directory** (folder)?
  * `[ -f "$path" ]` → Is it a regular **file**?
  * `[ -e "$path" ]` → Does it **exist** at all (file OR folder)?
  * `[ -s "$file" ]` → Does file exist and is **not empty**?
* **Numbers:**
  * `-eq` (equal), `-ne` (not equal)
  * `-lt` (less than), `-le` (less or equal)
  * `-gt` (greater than), `-ge` (greater or equal)
* **Text (Strings):**
  * `[ "$a" = "$b" ]` → equal
  * `[ "$a" != "$b" ]` → not equal
  * `[ -z "$a" ]` → empty string (zero length)

### Hands-On Drills
* **Drill 3.1 (Folder check):** Write `dir_guard.sh` that checks if `"backups"` is a directory (`-d`). If yes, print `"Exists"` and `ls "backups"`. If no, print `"Creating..."` and run `mkdir "backups"`. Run it **twice**!
* **Drill 3.2 (`elif` chain):** Set `role="viewer"` (test changing it to `"admin"`, `"editor"`, `"guest"`). Write an `if / elif / else / fi` checking `"$role"`:
  * `"admin"` → `"Full access"`
  * `"editor"` → `"Can edit"`
  * anything else → `"Read-only or unknown"`
* **Drill 3.3 (Break it on purpose):**
  1. Remove the space before `]` (`[ -d "backups"]`) → read the error.
  2. Delete `then` after `elif` → see `syntax error near unexpected token 'else'`.
  3. Delete `fi` → see `unexpected end of file`.

---

## Module 4: Inputs (`$1`, `$#`, `"$@"`) & User Prompts (`read -p`) & Exit Codes

### The Idea
Never hardcode values you want to change later. Pass them in when running the script—or ask a human interactively.

### Two Ways to Get Input
1. **Command-line arguments** (best for DevOps automation): `./deploy.sh web 8080`
   * `$1` = 1st argument (`web`), `$2` = 2nd (`8080`)
   * `$#` = how many arguments were passed (`2`)
   * `"$@"` = ALL arguments safely as separate items
2. **Interactive prompt** (best when asking a human):
   * `read -p "Enter name: " user_name`

### Exit Codes (`exit 0` vs `exit 1` & `$?`)
Every script ends with a hidden number from `0` to `255` stored in **`$?`**:
* **`0`** = Success (*"Everything worked"*)
* **`1` (or 1–255)** = Failure (*"Stop! Error!"*)
* `cmd1 && cmd2` → `cmd2` **only runs if `cmd1` exited with `0`**.

### Hands-On Drills
* **Drill 4.1 (Guard missing args):** Write `greet.sh`. At the top, check `if [ $# -eq 0 ]`. If true, print `"Usage: ./greet.sh <name>"` and `exit 1`. Otherwise print `"Welcome, $1!"`.
  * Test `./greet.sh` then run `echo $?` (must be `1`).
  * Test `./greet.sh && echo "Next step"` (`Next step` must NOT print).
  * Test `./greet.sh Iswat && echo "Next step"` (`Next step` MUST print).
* **Drill 4.2 (Prompt):** Write `login_sim.sh` that asks for username and favourite tool using two `read -p` lines, checks if username is empty (`[ -z "$username" ]`), and exits with `1` if empty!

---

## Module 5: Loops (`for` & `while`) + Math (`$(( ... ))`)

### The Idea
* **`for` loop:** *"Do this once for each item in a known list."*
* **`while` loop:** *"Keep repeating as long as a condition is true (or until `break`)."*
* **Math:** Wrap calculations in **`$(( ... ))`** (`count=$((count + 1))`). Without `$(( ... ))`, Bash treats numbers as text!

### Syntax Skeletons
**`for` loop:**
```bash
for item in "$@"
do
    echo "Checking: $item"
done
```

**`while` loop with a condition:**
```bash
count=3
while [ "$count" -gt 0 ]
do
    echo "Countdown: $count"
    count=$((count - 1))
done
```

**`while true` loop with `break`:**
```bash
while true
do
    read -p "Type 'q' to stop: " answer
    if [ "$answer" = "q" ]
    then
        break
    fi
done
```

### Hands-On Drills
* **Drill 5.1 (`for` over `"$@"`):** Rewrite `multi_check.sh` from memory: check `$# -eq 0`, then loop `for item in "$@"` and print whether each item is a directory (`-d`), file (`-f`), or missing. Test with a spaced name like `"my folder"` too!
* **Drill 5.2 (`while` countdown):** Write `countdown.sh` starting at `5` (or `$1`!) and counting down to `1`, then printing `"Liftoff!"`. *(Do NOT use `while true`—use `while [ "$num" -gt 0 ]`!)*
* **Drill 5.3 (`while true` + `break` + math):** Write `score_sum.sh` from memory: `sum=0`, ask for scores until `q`, add with `sum=$((sum + score))`, print final total on quit.
  * Remember the sneaky quirk: inside `$((sum + score))`, typing `"mike"` silently counts as `0`!

---

## Module 6: Functions, `local`, Comments & The Two Channels

### The Idea
A **function** is a named mini-script inside your script. Defining it does **not** run it—you must **call** it by name later.
* Put **`local`** on variables inside a function so they don't leak outside.
* Write **`# comments`** that accurately match what your code does.

### 🔥 The Two Channels Rule (Crucial!)
Bash functions have **two separate output channels**—never mix them up:

| Channel | Command inside function | How caller reads it | Used for... |
| :--- | :--- | :--- | :--- |
| **Channel 1 (Data / Text)** | `echo "$value"` | `res=$(my_func)` | Returning numbers (any size!), strings, file paths |
| **Channel 2 (Yes/No Status)** | `return 0` (Yes) / `return 1` (No) | `$?` **or** `if my_func` | Reporting success/failure (`0`–`255` ONLY!) |

**Why `return` breaks for math:** `return` only holds `0–255`. Returning `300` wraps around (`300 - 256 = 44`)!
And `result=$(my_func)` **only** captures `echo` (Channel 1)—if the function only uses `return`, `result` will be **empty**!

### Hands-On Drills
* **Drill 6.1 (Channel 1 — Data):** Write `double_num()` that takes `$1`, calculates `local ans=$(($1 * 2))`, and `echo "$ans"`. Call `big=$(double_num 500)` and print `"Double 500 is $big"` (proving `1000` works!).
* **Drill 6.2 (Channel 2 — `if my_func`):** Write `is_even()` that takes `$1`. Hint: remainder is `$(($1 % 2))`. If remainder `-eq 0`, `return 0`; else `return 1`. Test it using:
  ```bash
  if is_even 8
  then
      echo "Even!"
  else
      echo "Odd!"
  fi
  ```
* **Drill 6.3 (Multi-arg function):** Write `create_file()` taking `(file_name, is_script)`—creates the file with `touch` and adds `chmod u+x` only if `$2` is `"true"`. Call it 3 times and verify with `ls -l`.

---

## Module 7: 5 Repeatable Practice Katas (Do Without Looking!)

Pick one each day for 5 days and build it from a blank file:

1. **Kata 1 — `project_init.sh` (Scaffolder):**
   * Takes project folder names as arguments (`"$@"`), or asks with `read -p` if `$# -eq 0`.
   * Uses `setup_project()` returning `0` (created) or `1` (already exists, skipped).
   * Creates each folder + executable `run.sh` inside it (`echo '#!/bin/bash' > ...` and `echo "echo \"Running ...\"" >> ...`).
   * Counts newly created folders via `if setup_project "$name"` and prints total at the end.

2. **Kata 2 — `backup_file.sh` (Safe Backups):**
   * Takes 1 filename (`$1`). Exits `1` if `$# -eq 0` or if `! [ -f "$1" ]` (not a file).
   * Creates a `backups` folder if it doesn't exist (`-d`).
   * Copies the file (`cp "$1" "backups/$1.$(date +%F).bak"`) and prints `"Backed up!"`.

3. **Kata 3 — `menu.sh` (Interactive Tool):**
   * `while true` loop showing 3 options (`1: Show date`, `2: Show current folder`, `3: Quit`).
   * Uses `read -p` + `if / elif / else` to run the chosen action (each in its own function!) or `break` on `3`.

4. **Kata 4 — `inventory.sh` (Bulk Inspector):**
   * Loops over `"$@"` using a `for` loop.
   * Tracks **3 counters**: `dirs=0`, `files=0`, `missing=0`.
   * Prints all 3 totals at the end.

5. **Kata 5 — `safe_check.sh` (Channel 2 Validator):**
   * Write a function `has_text()` that checks `[ -n "$1" ]` (non-empty) and returns `0` or `1`.
   * Use `while true` + `read -p` + `if has_text "$input"` to keep asking until the user actually types something instead of hitting Enter!

---

## 🔧 Error Message Quick-Decoder

| Error you see | What it usually means |
| :--- | :--- |
| `Permission denied` | Forgot `chmod u+x script.sh` |
| `bad interpreter: No such file` | Typo in line 1 `#!/bin/bash` |
| `name: command not found` (at `var = val`) | Space before `=` in variable assignment |
| `val: command not found` (at `var= val`) | Space after `=` in variable assignment |
| `unexpected EOF while looking for matching "` | Opened a quote (`"` or `'`) and forgot to close it |
| `missing ']'` | Forgot space right before `]` in `[ ... ]` |
| `syntax error near unexpected token 'else'` | Usually forgot **`then`** on `if` or `elif` right above `else` |
| `syntax error near unexpected token 'done'` | Usually forgot **`fi`** to close an `if` inside a loop |
| `44` instead of `300` in `$?` | Used `return` (0–255 limit) instead of `echo` + `$(...)` |

---

## ✅ Mastery Checklist (CYF Self-Test)
Before moving on from Bash to the next DevOps tool, ask yourself:
1. **If I deleted all my `.sh` files right now, could I rewrite `project_init.sh` from scratch without copying?**
2. **Can I explain out loud *why* `$(( ... ))`, `\"`, `"$@"`, `return 0/1`, and `echo` + `$(...)` work the way they do?**

If **yes**—you don't just "know some Bash syntax." You actually **think** in Bash. 🚀