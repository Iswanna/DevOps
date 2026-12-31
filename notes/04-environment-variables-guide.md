# 🌍 The Zero-to-Confident Environment Variables & `$PATH` Practice Guide

## 1. What Are Environment Variables? (In Plain English)

Compare two things you already know:
* **Normal variable** (inside a `.sh` script): Like a **sticky note inside one room**. Only that single script can read it.
* **Environment variable**: Like a **whiteboard on the wall of your whole user session**. Your terminal, your Bash scripts, Python, Java, and Docker can **all** read it!

### Why Do Operating Systems & DevOps Use Them?
1. **Keep users separate:** Your Linux laptop can have multiple users (`iswat`, `guest`, `admin`). Environment variables store *your* own settings (`$USER`, `$HOME`, `$SHELL`, `$LANG`, `$EDITOR`) without messing up anyone else.
2. **Keep secrets OUT of code (Security!):** Apps need database passwords and API keys. If you write a password inside your code and push it to GitHub, everyone sees it! Instead, you store secrets as **environment variables on the server**, and your app reads them when it runs.
3. **Run the same code in Dev, Test, and Production:** Instead of editing code for each server, you keep the code identical and just change `DB_NAME` / `DB_URL` environment variables on each server.

### Naming Rule
By convention, environment variables are written in **`ALL_CAPS_WITH_UNDERSCORES`** (e.g., `DB_USERNAME`, `API_TOKEN`, `HOME`, `PATH`).

---

## 2. Module 1 — Inspecting Existing Environment Variables (`printenv`, `grep`, `echo`)

### ⚠️ #1 Beginner Trap: When to use `$` vs NO `$`!
* **`echo "$USER"`** → **USE `$`** (because you're asking Bash to swap in the value)
* **`printenv USER`** → **NO `$`** (because `printenv` wants the *name* of the variable; if you type `printenv $USER`, it looks for a variable literally named `iswat` and prints nothing!)

### 🧪 Hands-On Drills
1. **See everything:**
   ```bash
   printenv
   ```
2. **Scroll through it page-by-page** (press Space to scroll, **`q`** to quit):
   ```bash
   printenv | less
   ```
3. **Check 1 specific variable:**
   ```bash
   printenv USER
   printenv HOME
   printenv SHELL
   ```
4. **Search for matching variables using `grep`:**
   ```bash
   printenv | grep -i user
   printenv | grep -i lang
   ```
   *(The `-i` makes `grep` ignore uppercase/lowercase.)*
5. **Use them inside a command & a script:**
   * In your terminal: `echo "Logged in as $USER. Home folder is $HOME."`
   * Put that same line inside a small script `who_am_i.sh` (`#!/bin/bash`, `chmod u+x`) and run `./who_am_i.sh`—notice the script can read `$USER` and `$HOME` even though you never defined them inside the script!

---

## 3. Module 2 — Temporary Env Vars (`export` & `unset`)

### Why `export` Matters (Sticky Note vs Whiteboard!)
If you just type `APP_MODE="dev"`, it stays a normal variable inside your current shell—child scripts **cannot** see it.
Adding **`export`** puts it on the shared whiteboard so any script or app you launch from this terminal can read it!

### 🧪 Hands-On Drills
1. **Prove the difference between `VAR=` and `export VAR=`:**
   Create a 4-line script `check_env.sh` (`chmod u+x check_env.sh`):
   ```bash
   #!/bin/bash
   echo "Normal variable A: [$VAR_A]"
   echo "Exported variable B: [$VAR_B]"
   ```
   Now run these commands in your terminal:
   ```bash
   VAR_A="hello"
   export VAR_B="world"
   ./check_env.sh
   ```
   Look at the output: **`VAR_A` is empty inside the script, while `VAR_B` prints `world`!** That proves *why* `export` exists.

2. **Simulate app credentials & filter with `grep`:**
   ```bash
   export DB_USERNAME="myapp_user"
   export DB_PASSWORD="super_secret_password"
   export DB_NAME="dev_database"
   printenv | grep DB_
   ```
3. **Change a value (no `export` needed again since it's already exported):**
   ```bash
   DB_NAME="prod_database"
   printenv DB_NAME
   ```
4. **Delete an environment variable (`unset`, NO `$`!):**
   ```bash
   unset DB_PASSWORD
   printenv | grep DB_
   ```
   Notice `DB_PASSWORD` is gone!
5. **The "Close Terminal" Test:**
   Open a **second terminal tab/window** (`Ctrl + Shift + T` in VS Code or terminal) and run:
   ```bash
   printenv | grep DB_
   ```
   It prints **nothing**! Why? Because `export` in the terminal only lasts for **that one session**.

---

## 4. Module 3 — Permanent Env Vars (`~/.bashrc` & `source`)

### The Two Places Permanent Vars Live
1. **Just for YOUR user:** **`~/.bashrc`** (a hidden file in your home folder that Bash automatically runs every time you open a new terminal. If you used Zsh, it would be `~/.zshrc`).
2. **For ALL users on the server:** **`/etc/environment`** (requires `sudo` to edit—let's only *view* it safely with `cat /etc/environment`!).

### Why `source ~/.bashrc` Is Needed
Editing and saving `~/.bashrc` changes the file on disk—but your *already-open* terminal hasn't re-read that file yet. Running **`source ~/.bashrc`** tells your current terminal: *"Re-read my startup file right now!"*

### 🧪 Hands-On Drills
1. **Safely inspect the system-wide file (read-only):**
   ```bash
   cat /etc/environment
   ```
2. **Inspect the bottom of your personal `~/.bashrc`:**
   ```bash
   tail -n 15 ~/.bashrc
   ```
3. **Add a permanent practice variable:**
   * Open `~/.bashrc` (`vim ~/.bashrc` or `code ~/.bashrc`) and go to the very bottom (`Shift + g` in Vim!).
   * Add this line:
     ```bash
     export PRACTICE_DAY="awesome"
     ```
   * Save and close (`:wq` in Vim).
4. **Test BEFORE and AFTER `source`:**
   ```bash
   printenv PRACTICE_DAY     # Empty! Terminal hasn't reloaded yet.
   source ~/.bashrc
   printenv PRACTICE_DAY     # Prints: awesome!
   ```
5. **Survives a brand-new terminal:** Open a new terminal tab and run `printenv PRACTICE_DAY` → still prints **`awesome`**!
   *(Optional cleanup: when you're done practicing, you can delete that test line from `~/.bashrc` and run `unset PRACTICE_DAY`.)*

---

## 5. Module 4 — Understanding `$PATH` & Making Your Own Global Command

### What Is `$PATH`?
When you type `ls`, `mkdir`, or `docker`, how does Bash find the program without you typing `/usr/bin/ls`?
Bash looks inside the folders listed in **`$PATH`** (separated by colons `:`), in order from left to right!

See your `$PATH` cleanly one folder per line:
```bash
echo "$PATH" | tr ':' '\n'
```

### 🚨 GOLDEN SAFETY RULE FOR EDITING `$PATH`
**NEVER** write `PATH="/my/folder"` by itself! That wipes out `/usr/bin`, and suddenly `ls`, `cat`, and `vim` stop working!
**ALWAYS** include the existing `$PATH` like this:
```bash
PATH="$PATH:$HOME/my-bin"
```
That means: *"Keep ALL existing folders in `$PATH`, and tack my new folder onto the end."*

### 🧪 Hands-On Drill: Create Your Own `welcome` Command!
1. Create a personal folder for your own custom commands:
   ```bash
   mkdir -p ~/my-bin
   ```
2. Create a script called `welcome` (no `.sh` extension!) inside `~/my-bin`:
   ```bash
   vim ~/my-bin/welcome
   ```
   Put these lines inside (`i`, type, `Esc`, `:wq`):
   ```bash
   #!/bin/bash
   echo "Welcome to DevOps, $USER! Today is $(date +%A)."
   ```
3. Make it executable:
   ```bash
   chmod u+x ~/my-bin/welcome
   ```
4. **Test BEFORE adding to `$PATH`:**
   ```bash
   cd /tmp
   welcome
   ```
   Result: **`welcome: command not found`** (because `/tmp` and `~/my-bin` are not in `$PATH` yet!).
5. **Add `~/my-bin` to `$PATH` permanently:**
   * Open `~/.bashrc` (`vim ~/.bashrc`) and add at the very bottom:
     ```bash
     PATH="$PATH:$HOME/my-bin"
     ```
   * Save (`:wq`) and reload:
     ```bash
     source ~/.bashrc
     ```
6. **Test from ANYWHERE on your computer:**
   ```bash
   cd /tmp
   welcome
   which welcome
   ```
   It works from `/tmp` (or anywhere!), and `which welcome` points straight to `/home/iswat/my-bin/welcome`!

---

## 6. Repeatable 5-Minute Workouts (Practice Anytime!)

### 🏋️ Workout A — Dev vs Prod App Simulator
1. Write a script `run_app.sh` (`chmod u+x`) that does **NOT** define variables itself, and instead prints:
   * `"Running in environment: $APP_ENV"`
   * `"Connecting to database: $DB_NAME"`
   * If `[ -z "$API_KEY" ]`, print `"ERROR: Missing API_KEY!"` and `exit 1`.
2. Run `./run_app.sh` before exporting `API_KEY` → watch it fail with exit code `1`.
3. `export APP_ENV="dev"`, `export DB_NAME="dev_db"`, `export API_KEY="12345"` → run `./run_app.sh` → works!
4. Switch to `APP_ENV="prod"` and `DB_NAME="prod_db"` without touching `run_app.sh` → works!
5. Clean up with `unset APP_ENV DB_NAME API_KEY`.

### 🏋️ Workout B — `$PATH` Detective
1. Pick 3 tools (`ls`, `vim`, `bash`) and run `which ls vim bash` to see which folders they live in.
2. Run `echo "$PATH" | tr ':' '\n'` and verify those folders are in your `$PATH`.
3. Write a tiny 2-line script `today` inside `~/my-bin/` that prints `date`, `chmod u+x` it, `cd /`, and run `today`!

---

## 📌 Quick Cheat Sheet & Error Decoder

| Command | Meaning | Remember! |
| :--- | :--- | :--- |
| **`printenv`** | List all environment variables | `printenv \| grep DB` to filter |
| **`printenv NAME`** | Print 1 variable's value | **NO `$`** before `NAME`! |
| **`echo "$NAME"`** | Print 1 variable's value | **USE `$`** before `NAME`! |
| **`export NAME="val"`** | Create env var for this session | Disappears when terminal closes! |
| **`unset NAME`** | Delete an env var | **NO `$`** before `NAME`! |
| **`~/.bashrc`** | Startup file for permanent user vars | Run `source ~/.bashrc` after editing! |
| **`/etc/environment`** | System-wide vars for ALL users | Read with `cat /etc/environment` |
| **`PATH="$PATH:/dir"`** | Add `/dir` to your command search list | **Never** forget `$PATH:` or `ls`/`vim` break! |

### 🔧 Common Mistakes Decoder
* **`printenv $USER` prints nothing:** You put `$` on `printenv`. Remove it → `printenv USER`.
* **Script sees empty variable even though I ran `MY_VAR="hi"`:** You forgot **`export`** → `export MY_VAR="hi"`.
* **Edited `~/.bashrc` but `printenv` doesn't show it yet:** You forgot **`source ~/.bashrc`**!
* **`ls` / `cat` / `vim` suddenly say `command not found`:** You ran `PATH="/some/folder"` and accidentally erased `$PATH`. Close the terminal and open a new one (or fix `~/.bashrc` using `/bin/nano ~/.bashrc` and `source ~/.bashrc`).


## ✅ CYF Mastery Self-Test
You truly understand environment variables when you can explain out loud:
1. **Why** companies put DB passwords and API keys in environment variables instead of hardcoding them in app code.
2. The difference between **`VAR="x"`**, **`export VAR="x"`**, and putting `export VAR="x"` in **`~/.bashrc`**.
3. **Why** `$PATH` lets you type `welcome` or `docker` from anywhere—and why forgetting `$PATH:` inside `PATH="$PATH:/new"` breaks normal commands!