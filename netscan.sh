#!/data/data/com.termux/files/usr/bin/bash

IP=$(ip route get 1 | awk '{print $7;exit}')
NET=$(echo $IP | cut -d"." -f1-3)

show_info() {
  echo "Your IP: $IP"
  echo "Local Network: $NET.0/24"
}

ping_sweep() {
  echo "Scanning network: $NET.0/24"
  echo "-------------------------"
  for i in $(seq 1 254); do
    ping -c 1 -W 1 $NET.$i >/dev/null 2>&1 && echo "[+] Host up: $NET.$i"
  done
}

while true; do
  echo
  echo "=== Netscan Menu ==="
  echo "1) Show IP & Network"
  echo "2) Ping Sweep"
  echo "0) Exit"
  echo -n "Choose: "
  read choice
  case $choice in
    1) show_info;;
    2) ping_sweep;;
    0) exit;;
    *) echo "Invalid option";;
  esac
done
