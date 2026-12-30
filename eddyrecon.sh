#!/bin/bash
#Check if IP of target is entered
# ==========================================
#             EDDYRECON SCANNER
#          Network & Host Reconnaissance Tool
# ==========================================

# Terminal colors
GREEN='\033[0;32m'
CYAN='\033[0;36m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
WHITE='\033[1;37m'
RESET='\033[0m'

clear

echo -e "${GREEN}"
cat << "EOF"

███████╗██████╗ ██████╗ ██╗   ██╗
██╔════╝██╔══██╗██╔══██╗╚██╗ ██╔╝
█████╗  ██║  ██║██║  ██║ ╚████╔╝
██╔══╝  ██║  ██║██║  ██║  ╚██╔╝
███████╗██████║██████╔╝   ██║
╚══════╝╚════╝╚═════╝    ╚═╝

       E D D Y R E C O N
           SCANNER

Developed by: Ifeanyi Edwin Mgbolu 

github: https://github.com/EdwinDev-I 

EOF
echo -e "${RESET}"

echo -e "${CYAN}============================================${RESET}"
echo -e "${WHITE}        EDDYRECON RECONNAISSANCE ENGINE${RESET}"
echo -e "${CYAN}============================================${RESET}"

echo -e "${GREEN}[+] Initializing EddyRecon...${RESET}"
sleep 1

echo -e "${GREEN}[+] Loading scanning modules...${RESET}"
sleep 1

echo -e "${GREEN}[+] Checking Nmap dependency...${RESET}"

if ! command -v nmap >/dev/null 2>&1; then
    echo -e "${RED}[!] Nmap is not installed.${RESET}"
    echo "Install it using: sudo apt install nmap"
    exit 1
fi

echo ""

read -p "Enter target IP/domain>: " TARGET

read -p "Enter port range (e.g. 1-1000)>: " PORTS

# Validate port range

if [[ ! "$PORTS" =~ ^[0-9]+-[0-9]+$ ]]; then

    echo -e "${RED}[!] Invalid port range.${RESET}"

    exit 1

fi

START_PORT=${PORTS%-*}

END_PORT=${PORTS#*-}

if (( START_PORT < 1 || END_PORT > 65535 || START_PORT > END_PORT )); then

    echo -e "${RED}[!] Port range must be between 1 and 65535.${RESET}"

    exit 1

fi

if [[ -z "$TARGET" ]]; then

    echo -e "${RED}[!] Target cannot be empty.${RESET}"

    exit 1

fi

OUTPUT="scan_results.txt"

echo ""
echo -e "${CYAN}--------------------------------------------${RESET}"
echo -e "${WHITE} TARGET: ${YELLOW}$TARGET${RESET}"
echo -e "${WHITE} MODULE: ${GREEN}PORT & SERVICE DETECTION${RESET}"
echo -e "${CYAN}--------------------------------------------${RESET}"

 echo ""
 echo -e "${BLEU}[*] Starting EddyRecon scan...${RESET}"
# Run Enumeration scan for any tagert and save the results


 # Scan target and identify service versions

 nmap -sV -p "$PORTS" -T3 -oN "$OUTPUT" "$TARGET"

 STATUS=$?

 if [[ $STATUS -eq 0 ]]; then

    echo ""

    echo -e "${GREEN}[+] Scan completed successfully.${RESET}"

    echo -e "${GREEN}[+] Results saved to $OUTPUT${RESET}"

    echo ""

    echo -e "${CYAN}========== OPEN PORTS & SERVICES ==========${RESET}"

    grep -E '^[0-9]+/tcp[[:space:]]+open' "$OUTPUT"

    echo ""

    echo -e "${GREEN}[+] EddyRecon scan complete.${RESET}"

 else

    echo -e "${RED}[!] Scan failed. Check target and permissions.${RESET}"

 fi

 echo -e "${CYAN}==========================================${RESET}"
 
 

#If open port is found, run enum4linux.

 if nmap -Pn -p "$PORTS" --open "$TARGET" | grep -iq "open"
then    
  echo""
  echo "[+] Open ports found BOSS...!"
  echo "[+] Moving to Enum4linux."
  sleep 1

 enum4linux -U -S -P "$TARGET" >> "$OUTPUT"
   sleep 1

  echo""
  echo -e "${WHITE}[+] Results added to scan_results.txt.${RESET}"

  echo ""
   
  echo -e "${GREEN}[+] Enumeration completed successfully.${RESET}"
  echo -e "${GREEN}[+] Results saved to: $OUTPUT${RESET}"
  echo -e "${WHITE}[+] cat scan_results.txt${RESET}"
   
  echo ""
  echo -e "${CYAN}============================================${RESET}"
  echo -e "${WHITE}       EDDYRECON SCAN SUMMARY${RESET}"
  echo -e "${CYAN}============================================${RESET}"

  echo ""
  echo -e "${GREEN}[+] EddyRecon shutting down.${RESET}"
  echo -e "${CYAN}============================================${RESET}"
  
fi

 

 
