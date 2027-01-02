# 🌐 The Zero-to-Confident Networking Hands-On Practice Guide

## 0. The Big Picture (House → Street → City)
Before touching commands, picture your home Wi-Fi:
* **LAN (Local Area Network):** Your **house** (laptop, phone, printer all talking locally).
* **WAN (Wide Area Network):** The **outside world / Internet** (Facebook, Google, cloud servers).
* **Switch:** The **hallway messenger** inside your house—delivers data between devices *inside* the same LAN.
* **Router (also called your Gateway):** The **front door** of your house—connects your LAN to the WAN (Internet).

---

## 1. Module 1 — IP Addresses, Subnets & CIDR (`/24` vs `/16`)

### The Idea (In Plain English)
Every device on a network needs an address, like **`192.168.1.25`**.
* An **IPv4 address** is made of **32 bits** (ones and zeros), split into **4 numbers (octets)** separated by dots.
* Each number can only go from **`0` to `255`** (because 8 zeros = `0`, and 8 ones = `255`).
* So every IPv4 address lies between `0.0.0.0` and `255.255.255.255`.

### What Is a Subnet Mask & CIDR (`/24` vs `/16`)?
Think of an IP address like **`StreetName . HouseNumber`**:
* **`255`** in a subnet mask means **LOCKED** (same neighborhood/LAN).
* **`0`** in a subnet mask means **FREE** (any house number `0–255` inside that LAN).

| Subnet Mask | Shorthand (CIDR) | What is LOCKED vs FREE? | Example LAN Range |
| :--- | :--- | :--- | :--- |
| `255.255.255.0` | **`/24`** (24 bits locked) | First **3** numbers locked, last **1** free | `192.168.0.0` → `192.168.0.255` |
| `255.255.0.0` | **`/16`** (16 bits locked) | First **2** numbers locked, last **2** free | `192.168.0.0` → `192.168.255.255` |

### The 3 Things Every Device Needs to Communicate
1. **IP Address** (Who am I?)
2. **Subnet Mask** (Who is inside my local neighborhood vs outside?)
3. **Gateway** (Where is my router/front door to reach the internet?)

### 🧪 Hands-On Lab 1: Inspect YOUR Real Linux Network
*(Note: Newer Ubuntu/Xubuntu systems use modern `ip` instead of older `ifconfig`. Both show the same facts!)*
1. **Find your IP address and CIDR subnet:**
   ```bash
   ip addr
   ```
   Look for `inet` (ignore `127.0.0.1`—that's `lo`, your computer talking to *itself*!). Find the one on `eth0`, `enp...`, or `wlan0` / `wlp...`—it will look like `192.168.x.x/24`.
   * **Ask yourself:** Looking at `/24`, which 3 numbers are locked for your LAN?
2. **Find your Router / Gateway IP:**
   ```bash
   ip route
   ```
   Look at line 1: **`default via 192.168.x.x`** — that IP is your **Router / Gateway**!
3. *(Optional: If you want the classic `ifconfig` command from the video too, install it with `sudo apt update && sudo apt install -y net-tools`, then run `ifconfig`.)*

---

## 2. Module 2 — NAT (Network Address Translation)

### The Idea
Imagine an apartment building:
* Inside the building, apartments are named `#101`, `#102`, `#103` (**private LAN IPs** like `192.168.1.10`).
* Another building across town *also* has apartments `#101`, `#102`, `#103`! Why don't mailmen get confused?
* Because to the outside world, every letter uses the **building's unique street address** (your **Router's public IP**)!

When your laptop visits a website, your **Router swaps your private LAN IP for its own public IP**—that is **NAT**.
* **Why NAT matters:**
  1. **Security:** Strangers on the internet cannot see or directly poke your laptop's private IP.
  2. **IP Reuse:** Millions of homes and companies can all reuse `192.168.0.x` internally without colliding (saving us from running out of IPv4 addresses!).

### 🧪 Hands-On Lab 2: Compare Your Private IP vs Public NAT IP
1. Look at your **private LAN IP** from `ip addr` (probably `192.168.x.x` or `10.x.x.x`).
2. Now ask an outside server what **public IP** it sees from your router:
   ```bash
   curl -s ifconfig.me
   echo ""
   ```
   *(If `curl` isn't installed: `sudo apt install -y curl`, or just search "what is my ip" in your browser.)*
3. Compare the two numbers—they are completely different! That difference is **NAT** in action.

---

## 3. Module 3 — Ports & Firewalls (Doors & Security Guards)

### The Idea
* **IP Address** = the **street address** of a building (your server).
* **Port** = a numbered **door** on that building (`0` to `65535`). Different apps listen at different doors!
* **Firewall** = the **security guard** standing outside, deciding which doors are **unlocked** and which visitors (IPs) are allowed inside.

### Famous Default Ports to Know in DevOps
| Application | Standard Port |
| :--- | :--- |
| **SSH** (remote Linux terminal) | **`22`** |
| **HTTP** (normal web traffic) | **`80`** |
| **HTTPS** (encrypted web traffic) | **`443`** |
| **MySQL** database | **`3306`** |
| **PostgreSQL** database | **`5432`** |

**Rule:** Two apps **cannot** listen on the exact same port at the same time—otherwise the second one crashes with **`Address already in use`**!

### 🧪 Hands-On Lab 3: Open a Real Port & Crash It On Purpose!
Let's start a real mini web server on port **`8000`** using Python (already built into Linux):
1. **In Terminal 1**, start the server:
   ```bash
   python3 -m http.server 8000
   ```
   Leave it running!
2. **In Terminal 2**, inspect active listening ports and running processes:
   ```bash
   ss -tulnp
   ```
   *(Or `netstat -tulnp` if `net-tools` is installed. Flags: `-t` TCP, `-u` UDP, `-l` listening, `-n` numbers, `-p` program!)*
   Look for **`8000`** in the list!
3. Also check the running process with **`ps`**:
   ```bash
   ps aux | grep python3
   ```
4. Visit your server from Terminal 2:
   ```bash
   curl http://localhost:8000
   ```
5. **Break it on purpose (Port Collision!):** In Terminal 2, try starting a *second* server on the exact same port `8000`:
   ```bash
   python3 -m http.server 8000
   ```
   Watch it fail with **`OSError: [Errno 98] Address already in use`**!
6. Now try port **`8001`** instead—it works, because `8001` is a different door! Press **`Ctrl + C`** in both terminals to stop the servers, then run `ss -tulnp` again to confirm doors `8000` and `8001` are closed.

---

## 4. Module 4 — DNS (Domain Name Service)

### The Idea
Computers only route to **IP numbers** (`142.250.187.206`), while humans remember **names** (`google.com`).
**DNS** is the **Internet's Phonebook** that translates `google.com` → `142.250.187.206`.

### How Domain Names Are Organized (Read Right-to-Left!)
Take `courses.techworld.com.` (the invisible `.` at the end is the **Root**!):
1. **`.` (Root):** 13 root server clusters (`A`–`M`) worldwide.
2. **`.com` (TLD — Top-Level Domain):** Categories like `.com` (commercial), `.org` (non-profit), `.edu` (education), `.gov` (government), `.mil` (military), `.net` (network), plus country TLDs (`.uk`, `.de`, `.fr`). Managed by **ICANN**.
3. **`techworld.com` (Domain):** The unique name a person/company buys.
4. **`courses` (Subdomain):** Separate apps/servers inside that company (`courses.techworld.com`, `workshops.techworld.com`).

### How Your Computer Looks Up an IP (The 4-Step Relay Race)
When you visit a brand-new site `facebook.com`:
1. Your laptop asks your **Recursive Resolver** (usually your ISP).
2. If not cached, it asks a **Root Server** → *"I don't know `facebook.com`, ask the `.com` TLD server!"*
3. `.com` TLD Server → *"Ask `facebook.com`'s Authoritative Name Server!"*
4. **Authoritative Name Server** → *"Here is the exact IP!"*
5. Both the resolver and your computer **cache** (remember) the answer for a while so next time is instant!

### 🧪 Hands-On Lab 4: Spy on DNS Live
1. **Translate a domain name to an IP:**
   ```bash
   nslookup google.com
   ```
   Look at the **top** `Server:` line (that's the DNS server your computer asked!) and the **bottom** `Address:` line(s) (Google's real IPs!).
2. **Compare a domain vs subdomain:**
   ```bash
   nslookup github.com
   nslookup docs.github.com
   ```
   Notice they can point to completely different IP addresses (different servers)!
3. **Reverse lookup (IP → Domain Name):**
   ```bash
   nslookup 8.8.8.8
   ```
   See who owns `8.8.8.8` (`dns.google`)!
4. **Bonus — Watch the Root → TLD → Authoritative relay race live:**
   ```bash
   dig +trace example.com
   ```

---

## 5. Module 5 — Your 5-Step Network Troubleshooting Playbook

Whenever a server or website says **"Connection refused"** or **"Can't reach host"**, run these 5 checks in order:

| Step | Question | Command to run |
| :--- | :--- | :--- |
| **1** | **Do I have an IP & Gateway?** | `ip addr` and `ip route` (or `ifconfig`) |
| **2** | **Can I reach the internet by IP?** | `ping -c 4 8.8.8.8` *(Always use `-c 4` on Linux, or `ping` runs forever until `Ctrl + C`!)* |
| **3** | **Is DNS translating names properly?** | `nslookup google.com` and `ping -c 4 google.com` |
| **4** | **Is my app actually running?** | `ps aux \| grep <app_name>` |
| **5** | **Is it listening on the expected port?** | `ss -tulnp` (or `netstat -tulnp`) |

**Pro Troubleshooting Secret:**
* If `ping -c 2 8.8.8.8` **works**, but `ping -c 2 google.com` **fails** → your internet works, **DNS is broken**!
* If `ps aux` shows your app is running, why might external users still get blocked? → Check the **port** (`ss -tulnp`) and the **Firewall**!

---

## 6. Repeatable 10-Minute Workouts (Practice Anytime!)

### 🏋️ Workout A — Network Detective
Without looking at the notes:
1. Find your private IP, your subnet CIDR (`/24`?), and your Router/Gateway IP.
2. Find your public NAT IP.
3. Ping your **Router/Gateway IP** 4 times (`ping -c 4 <gateway_ip>`), then ping `google.com` 4 times. Notice how much faster pinging your local router is (under ~5 ms) vs the internet!

### 🏋️ Workout B — Port Collision & Cleanup
1. Start `python3 -m http.server 9000` in Terminal 1.
2. In Terminal 2, prove it's alive using **3 different commands**: `ps aux | grep 9000`, `ss -tulnp | grep 9000`, and `curl -I http://localhost:9000`.
3. Try launching a second server on `9000` to trigger `Address already in use`, then stop Terminal 1 with `Ctrl + C` and confirm `ss -tulnp | grep 9000` is empty.

### 🏋️ Workout C — DNS Investigator
Pick 3 websites you use daily (e.g., `github.com`, `wikipedia.org`, `bbc.co.uk`):
1. Run `nslookup` on each and note their IPs.
2. Pick one returned IP and run `nslookup <that_ip>` (reverse lookup) to see what hostname comes back.
3. Run `dig +trace <domain>` and point out the **Root (`.`)**, **TLD (`.com`/`.org`)**, and **Authoritative** hops!

---

## ✅ CYF Mastery Self-Test
You truly understand networking basics when you can explain out loud (without notes):
1. When you type `facebook.com` in your browser, what happens at each step involving **DNS**, **Switch**, **Router/Gateway**, **NAT**, **Port 80/443**, and **Firewall**?
2. What is the difference between **`192.168.1.0/24`** and **`192.168.0.0/16`**?
3. If your Python/Node app says **`Address already in use`** or **`Connection refused`**, which exact Linux commands do you run first to find out why? 🚀