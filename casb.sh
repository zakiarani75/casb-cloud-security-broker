#!/bin/bash

# ==========================================
# CLOUD ACCESS SECURITY BROKER (CASB)
# Author: Zakia Rani 🩷
# GitHub: https://github.com/zakiarani75
# ==========================================

GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
BOLD='\033[1m'
NC='\033[0m'

VERSION="2.0.0"

show_banner() {
    clear
    echo -e "${GREEN}${BOLD}"
    echo "  ╔══════════════════════════════════════════════════════╗"
    echo "  ║      CLOUD ACCESS SECURITY BROKER (CASB)            ║"
    echo "  ║          Author: Zakia Rani 🩷                      ║"
    echo "  ║      Version: $VERSION                              ║"
    echo "  ╚══════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

show_help() {
    echo -e "${GREEN}${BOLD}USAGE:${NC}"
    echo "  bash casb.sh [OPTION]"
    echo ""

    echo -e "${GREEN}${BOLD}OPTIONS:${NC}"
    echo -e "  ${GREEN}--scan, -s${NC}         Scan cloud services"
    echo -e "  ${GREEN}--monitor, -m${NC}      Monitor cloud activity"
    echo -e "  ${GREEN}--threat, -t${NC}       Threat detection"
    echo -e "  ${GREEN}--logs, -l${NC}         View logs"
    echo -e "  ${GREEN}--help, -h${NC}         Show help"
}

setup_environment() {

    echo -e "${GREEN}[+] Setting up CASB Environment...${NC}"

    mkdir -p core config logs reports

    echo -e "${GREEN}[+] Installing dependencies...${NC}"

    sudo apt update

    sudo apt install curl jq nmap openssl -y

    echo -e "${GREEN}[+] Creating service configuration...${NC}"

cat > config/services.conf <<EOF
AWS=https://aws.amazon.com
Azure=https://azure.microsoft.com
GCP=https://cloud.google.com
Dropbox=https://dropbox.com
Salesforce=https://salesforce.com
Office365=https://office.com
BanoQabil=https://banoqabil.pk
EOF

cat > config/policies.conf <<EOF
BLOCK_SHADOW_IT=true
ENFORCE_ENCRYPTION=true
MONITOR_FILE_SHARING=true
BLOCK_MALICIOUS_DOWNLOADS=true
LOG_ALL_ACCESS=true
MAX_SESSION_HOURS=8
EOF

echo -e "${GREEN}[✓] Setup Complete!${NC}"
}

scan_services() {

    echo -e "${YELLOW}[+] Scanning Cloud Services...${NC}"

    while read line; do

        service=$(echo $line | cut -d '=' -f1)
        url=$(echo $line | cut -d '=' -f2)

        echo -e "${GREEN}[*] Checking $service -> $url${NC}"

        curl -Is $url | head -n 1

    done < config/services.conf

    echo ""

    echo -e "${GREEN}[✓] Scan Completed${NC}"
}

monitor_activity() {

    echo -e "${YELLOW}[+] Monitoring Cloud Activity...${NC}"

    for i in {1..5}; do

        echo "$(date) : Cloud access monitored" >> logs/activity.log

        echo -e "${GREEN}[*] Monitoring active...${NC}"

        sleep 2

    done

    echo -e "${GREEN}[✓] Monitoring Finished${NC}"
}

threat_detection() {

    echo -e "${RED}[+] Running Threat Detection...${NC}"

    nmap scanme.nmap.org

    echo -e "${GREEN}[✓] Threat Scan Completed${NC}"
}

view_logs() {

    echo -e "${GREEN}[+] Showing Logs...${NC}"

    cat logs/activity.log 2>/dev/null || echo "No logs found"
}

show_banner

setup_environment

case "$1" in

    --scan|-s)
        scan_services
        ;;

    --monitor|-m)
        monitor_activity
        ;;

    --threat|-t)
        threat_detection
        ;;

    --logs|-l)
        view_logs
        ;;

    --help|-h)
        show_help
        ;;

    *)
        show_help
        ;;
esac
