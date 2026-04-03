# Cyb3rr SU - Fake Root Environment

**Cyb3rr SU** is a **simulation of a root environment** for Android/Termux.  
It is designed for **educational and demonstration purposes only**.  

> ⚠️ **DISCLAIMER:**  
> - No actual kernel exploits are used.  
> - This project does **not root your device**.  
> - Any “root” prompts or messages are purely visual.  
> - The author is **not responsible** for any misuse.  

---

## Features

- Simulates root installation messages
- Provides a **pseudo-root prompt**: `root@Android`
- Fake operations like:
  - UID 0 attempt
  - SELinux check
  - Binary injection
- Automatically creates a `su` script in `~/bin`
- Works with **Termux + PRoot-Distro** (Debian)

---

## Installation

Clone the repository and run the installer:

```bash
pkg update -y && pkg upgrade -y
pkg install git -y

git clone https://github.com/<YOUR_USERNAME>/cyb3rr-su.git
cd cyb3rr-su

bash install.sh
