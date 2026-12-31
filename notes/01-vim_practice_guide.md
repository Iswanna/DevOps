# ⚡ The Zero-to-Confident Vim Workshop Guide

## 1. Why Learn Vim When VS Code Exists?
In DevOps, you won't always have a mouse or a graphical editor:
* **Remote servers:** When you SSH into a cloud Linux server, there is **no VS Code**—only a black terminal window. `vi` or `vim` is almost always there.
* **Speed for tiny edits:** Changing 1 port number or commenting out 1 line in a config file takes 3 seconds in Vim instead of opening a whole GUI app.
* **Everyday DevOps tasks:** Git uses Vim by default when you write commit messages in the terminal, and engineers constantly inspect Kubernetes YAML files right in the terminal.

---

## 2. Check & Install Vim (Xubuntu / Ubuntu)
First, check if `vim` is installed on your Linux machine:
```bash
which vim
```
If it prints nothing (or `vim` says `command not found`), install it with:
```bash
sudo apt update && sudo apt install -y vim
```

Create a clean practice folder so you can break files safely anytime:
```bash
mkdir -p ~/vim-gym
cd ~/vim-gym
```

---

## 3. The #1 Secret of Vim (How Even a Baby Gets It!)

In Notepad or VS Code, there is **1 mode**: press the `d` key → it types the letter `d`.

**Vim has 2 main modes.** Think of Vim like a car:
* **Command Mode (Default when you open a file):** Your keyboard is a **remote control** (like Park/Steering). Keys do **NOT** type letters—they trigger actions (`d` = delete, `u` = undo, `i` = switch to typing).
* **Insert Mode:** Your keyboard is a **normal typewriter**. You see **`-- INSERT --`** at the bottom left of the screen.

### 🆘 The Golden Panic Button: **`Esc`**
If you ever feel lost, see weird things happening, or aren't sure what mode you're in:
> **Press `Esc` twice!**
That *always* puts you safely back in **Command Mode** (no `-- INSERT --` at the bottom).

---

## 4. Workshop Part 1 — Open, Edit, Save (`:wq`) & Discard (`:q!`)

Every single time you open Vim, you will exit in one of two ways (always press **`Esc`** first!):
* **`:wq`** + Enter → **W**rite (save) and **Q**uit
* **`:q!`** + Enter → **Q**uit and throw away all changes (**`!`** = force discard!)

### 🧪 Drill 1: Create, Edit, and Save (`:wq`)
1. Open (and create) a new file:
   ```bash
   vim hello.txt
   ```
2. You start in **Command Mode**. Try pressing `j` or `k`—nothing gets typed!
3. Press **`i`** (for **I**nsert). Look at the bottom left: it now says **`-- INSERT --`**.
4. Type these two lines:
   ```text
   Hello Vim!
   I am learning DevOps.
   ```
5. Press **`Esc`** (notice `-- INSERT --` disappears—you're back in Command Mode!).
6. Type **`:wq`** and press **Enter** (watch the bottom-left corner as you type `:wq`).
7. **Verify with `cat`:**
   ```bash
   cat hello.txt
   ```
   You should see your 2 lines!

### 🧪 Drill 2: Make a Mess and Throw It Away (`:q!`)
1. Re-open the file:
   ```bash
   vim hello.txt
   ```
2. Press **`i`** to enter Insert Mode and type `OOPS GARBAGE TEXT DO NOT SAVE`.
3. Pretend you panicked and want to undo everything and get out without saving:
   * Press **`Esc`**
   * Type **`:q!`** and press **Enter**
4. **Verify with `cat`:**
   ```bash
   cat hello.txt
   ```
   The garbage text is **gone**—only your original 2 lines are there!

---

## 5. Workshop Part 2 — Build a Real Practice File (`config.yaml`)

Let’s create a realistic 16-line Kubernetes-style config file so you can practice jumping, deleting, searching, and replacing just like in the lecture. Run this block once in your terminal:

```bash
cat << 'EOF' > config.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: nginx-deployment
  labels:
    app: nginx
spec:
  replicas: 2
  template:
    metadata:
      labels:
        app: nginx
    spec:
      containers:
      - name: nginx
        image: nginx:1.25
        ports:
        - containerPort: 80
EOF
```

Now open it in Vim (notice the nice syntax colors!):
```bash
vim config.yaml
```
*(Helpful tip: Press `Esc`, type **`:set number`**, and press **Enter** to turn on line numbers so you can watch your jumps work!)*

---

## 6. Workshop Part 3 — Delete & Undo (Command Mode)

Make sure you are in **Command Mode** (press **`Esc`**) for all of these:
* **`dd`** → Delete the **1 line** your cursor is on
* **`d10d`** (or `10dd`) → Delete **10 lines** at once!
* **`u`** → **Undo** the last change (press `u` again to keep undoing!)
* *(Bonus: **`Ctrl + r`** = Redo if you pressed `u` one too many times.)*

### 🧪 Drill 3: Delete & Undo
1. Inside `vim config.yaml`, move your cursor down to line 8 (`replicas: 2`) using the Down arrow (or `j`).
2. Press **`dd`** → line 8 disappears!
3. Press **`u`** → line 8 comes right back!
4. Move to line 1 (`1G` — see next part!) and type **`d10d`** → 10 lines vanish at once!
5. Press **`u`** → all 10 lines come right back!

---

## 7. Workshop Part 4 — Lightning-Fast Jumping

Instead of holding down arrow keys across a 200-line file, use these 4 shortcuts from **Command Mode** (`Esc` first):
* **`0`** *(zero)* → Jump to the **very start** of the current line (stays in Command Mode)
* **`$`** → Jump to the **very end** of the current line (stays in Command Mode)
* **`A`** *(`Shift + a`)* → Jump to the end of the line **AND switch straight into Insert Mode**!
* **`<line>G`** *(e.g. `12` then `Shift + g`)* → Jump straight to that **line number**!

### 🧪 Drill 4: Jump Like a Pro
Inside `vim config.yaml` (with `:set number` on):
1. Type **`12G`** (`1`, `2`, then `Shift + g`) → cursor jumps straight to line 12 (`app: nginx`)!
2. Type **`18G`** → jumps to line 18 (`- containerPort: 80`).
3. Press **`0`** → cursor snaps to the left edge of line 18.
4. Press **`$`** → cursor snaps to the `0` at the end of line 18.
5. Press **`A`** (`Shift + a`) → cursor jumps to the end **and** `-- INSERT --` appears!
   * Type ` # web port`
   * Press **`Esc`**
   * Press **`u`** to undo that edit.

---

## 8. Workshop Part 5 — Search (`/`) & Find-and-Replace (`:%s/.../.../g`)

### Searching (`/`)
In **Command Mode** (`Esc` first):
* **`/nginx`** + Enter → Jumps to the first `nginx`
* **`n`** → Jump to the **next** match
* **`N`** *(`Shift + n`)* → Jump to the **previous** match

### Replace Everywhere (`:%s/old/new/g`)
Don't memorize this blindly—read what each piece means:
* **`:`** → open command bar at the bottom
* **`%`** → check **every line** in the file
* **`s`** → **s**ubstitute (replace)
* **`/nginx/webapp/`** → find `nginx`, replace with `webapp`
* **`g`** → **g**lobal (replace *all* matches on a line, not just the first one!)

### 🧪 Drill 5: Search & Replace
Inside `vim config.yaml`:
1. Press **`Esc`**, type **`/nginx`**, press **Enter**.
2. Press **`n`** several times to hop through every `nginx`. Press **`N`** to hop backwards!
3. Now replace every `nginx` with `webapp`:
   * Press **`Esc`**
   * Type **`:%s/nginx/webapp/g`** and press **Enter**.
   * Look at the bottom status bar—Vim tells you how many substitutions it made!
4. Press **`u`** to undo it all in 1 keystroke!
5. Exit without saving (`:q!`).

---

## 9. Repeatable Workouts (Practice These Anytime!)

Try completing these **without looking at the cheat sheet**—time yourself!

### 🏋️ Workout 1 — 60-Second Survival
1. Open a new file `vim notes.txt`.
2. Switch to Insert Mode, write 3 lines, save & quit (`:wq`), verify with `cat notes.txt`.
3. Open `vim notes.txt` again, type messy text, discard & quit (`:q!`), verify with `cat notes.txt` that the original 3 lines are untouched.

### 🏋️ Workout 2 — Config Surgery (on `config.yaml`)
1. Open `vim config.yaml` and turn on line numbers (`:set number`).
2. Jump straight to line 18 (`18G`), use `A` (`Shift + a`) to change `80` to `8080` (use Backspace in Insert Mode!).
3. Press `Esc`, replace every `nginx` with `web-api` (`:%s/nginx/web-api/g`).
4. Delete line 8 (`8G` then `dd`).
5. Save and quit (`:wq`), then verify with `cat config.yaml`.

### 🏋️ Workout 3 — Bulk Delete & Rescue
1. Open `vim config.yaml`.
2. Jump to line 5 (`5G`) and delete 6 lines (`d6d`).
3. Rescue them with `u`.
4. Jump to the end of line 1 (`1G` then `$`), jump back to start (`0`), then exit cleanly (`:q!`).

---

## 📌 The 12-Command Vim Cheat Sheet (95% of Daily DevOps Work)

| Always press `Esc` first! | What it does |
| :--- | :--- |
| **`i`** | Switch to **Insert Mode** (start typing) |
| **`Esc`** | Switch back to **Command Mode** (panic button!) |
| **`:wq`** + Enter | **Save** and **Quit** |
| **`:q!`** + Enter | **Quit WITHOUT saving** (discard changes) |
| **`dd`** | Delete **1 line** |
| **`d10d`** | Delete **10 lines** (change `10` to any number!) |
| **`u`** | **Undo** last change |
| **`0`** | Jump to **start** of current line |
| **`$`** | Jump to **end** of current line |
| **`A`** (`Shift+a`) | Jump to **end** of line **+ Insert Mode** |
| **`12G`** (`12` + `Shift+g`) | Jump to **line 12** (change `12` to any line!) |
| **`/word`** + Enter (`n` / `N`) | **Search** for `word` (`n` = next, `N` = previous) |
| **`:%s/old/new/g`** + Enter | **Replace all** `old` with `new` in the whole file |

---

## ✅ Mastery Self-Test (CYF Check)
You've officially conquered Vim basics when you can:
1. Open any file in Vim, edit line 12, replace a word across the whole file, and save (`:wq`) **without touching your arrow keys or mouse once**.
2. Explain out loud **why** pressing `i` vs `Esc` matters, and the difference between **`:wq`** and **`:q!`**. 🚀