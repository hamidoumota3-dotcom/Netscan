#!/data/data/com.termux/files/usr/bin/bash

GREEN="\033[0;32m"
CYAN="\033[0;36m"
RED="\033[0;31m"
NC="\033[0m"

IP=$(ip route get 1 | awk '{print $7;exit}')
NET=$(echo $IP | cut -d"." -f1-3)
MAX_JOBS=20
REPORT="netscan_report.txt"
TMP_HOSTS="/tmp/netscan_hosts.txt"

show_info() {
  echo -e "${CYAN}Your IP:${NC} $IP"
  echo -e "${CYAN}Local Network:${NC} $NET.0/24"
}

ping_sweep_fast() {
  : > "$TMP_HOSTS"
  jobs=0
  for i in $(seq 1 254); do
    (
      ping -c 1 -W 1 $NET.$i >/dev/null 2>&1 && \
      echo "$NET.$i" >> "$TMP_HOSTS"
    ) &
    jobs=$((jobs+1))
    if [ "$jobs" -ge "$MAX_JOBS" ]; then
      wait
      jobs=0
    fi
  done
  wait
}

autorun() {
  echo -e "${GREEN}Autorun started (Discovery & Analysis only)${NC}"
  echo "Netscan Report" > "$REPORT"
  echo "===============" >> "$REPORT"
  echo "IP: $IP" >> "$REPORT"
  echo "Network: $NET.0/24" >> "$REPORT"
  echo >> "$REPORT"

  ping_sweep_fast

  if [ ! -s "$TMP_HOSTS" ]; then
    echo "No live hosts found." >> "$REPORT"
    echo -e "${RED}No hosts found.${NC}"
    exit
  fi

  echo "Live Hosts:" >> "$REPORT"
  cat "$TMP_HOSTS" >> "$REPORT"
  echo >> "$REPORT"

  echo "Nmap Discovery:" >> "$REPORT"
  nmap -sn -iL "$TMP_HOSTS" >> "$REPORT"

  echo -e "${CYAN}Autorun finished. Report saved to $REPORT${NC}"
}

# ---- Autorun Flag ----
if [ "$1" = "--autorun" ]; then
  autorun
  exit
fi

# ---- Menu ----
while true; do
  echo
  echo -e "${CYAN}=== Netscan Menu ===${NC}"
  echo "1) Show IP & Network"
  echo "2) Fast Ping Sweep"
  echo "3) Autorun (Scan + Report)"
  echo "0) Exit"
  echo -n "Choose: "
  read choice
  case $choice in
    1) show_info;;
    2) ping_sweep_fast && echo -e "${GREEN}Ping sweep done.${NC}";;
    3) autorun;;
    0) echo -e "${RED}Bye!${NC}"; exit;;
    *) echo -e "${RED}Invalid option${NC}";;
  esac
done
