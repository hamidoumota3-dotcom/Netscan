# Netscan

Netscan is a lightweight **network discovery and analysis tool** designed for learning and defensive security awareness.

It automates basic reconnaissance tasks such as host discovery and service detection, then provides **read-only analysis and reporting**.

> ⚠️ Netscan does NOT perform exploitation, attacks, or Metasploit automation.

---

## ✨ Features

- Automatic local network detection
- Fast ping sweep
- Nmap host discovery (`-sn`)
- Autorun mode (scan + report)
- Clean CLI menu
- Designed for Termux / Linux

---

## 🚀 Installation (Termux)

```bash
pkg update && pkg upgrade -y
pkg install git nmap -y
git clone https://github.com/hamidoumota3-dotcom/Netscan.git
cd Netscan
chmod +x netscan.sh
./netscan.sh
./netscan.sh --autorun


