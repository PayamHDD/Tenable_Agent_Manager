#!/usr/bin/env bash
#-Metadata----------------------------------------------------#
#  Filename: installer (v1.0.0)          (Update: 2026-08-11) #
#-Info--------------------------------------------------------#
#  Fast Tenable Agent Installer                               #
#-Author(s)---------------------------------------------------#
#  Payam                                                      #
#-Operating System--------------------------------------------#
#  Tested on Rocky/Oracle Linux                               #
#-------------------------------------------------------------#


# ==========================================
# Initializing
# ==========================================
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

if [[ ! -f "$SCRIPT_DIR/TenableAgentMGR.conf" ]]; then
    echo "ERROR: TenableAgentMGR.conf file missing or not found." >&2
    exit 1
fi

source "$SCRIPT_DIR/TenableAgentMGR.conf"
ENGINE_DIR="$SCRIPT_DIR/$ENGINE_DIR"
LOG_DIR="$SCRIPT_DIR/$LOG_DIR"

# ==========================================
# Check Permissions
# ==========================================

check_permissions() {

    if [[ $EUID -ne 0 ]]; then
        echo "ERROR: Root privileges are required." >&2
        exit 1
    fi

}

# ==========================================
# Bannaer
# ==========================================
goBanner() {
  local colors=("$RED" "$YELLOW" "$GREEN" "$CYAN" "$BLUE") i=0 line
  while IFS= read -r line; do
    printf '%s%s%s\n' "${colors[i++ % 5]}" "$line" "$RESET"
  done <<'EOF'
    ___                    __  ____           __        ____         
   /   | ____ ____  ____  / /_/  _/___  _____/ /_____ _/ / /__  _____
  / /| |/ __ `/ _ \/ __ \/ __// // __ \/ ___/ __/ __ `/ / / _ \/ ___/
 / ___ / /_/ /  __/ / / / /__/ // / / (__  ) /_/ /_/ / / /  __/ /    
/_/  |_\__, /\___/_/ /_/\__/___/_/ /_/____/\__/\__,_/_/_/\___/_/     
      /____/    
EOF
  echo -e "${RESET}  v{${RED}${VERSION}${RESET}} by ${GREEN}@YourName${RESET}"
  echo -e "${YELLOW}AgentInstaller ${RESET}- Remote Tool Installer over SSH${RESET}"
  echo -e "\t https://github.com/yourname/agentinstaller\n"
}

# ==========================================
# Help
# ==========================================
goHelp() {
  echo "${$0} [commands] [Flags] <IP>/<IP File>"
  echo "Commands:"
  echo "---------"
  echo "--help            To show this help"
  echo "--local           To run the script in a local computer"
  echo "--remote          To run the script as a remote manager"
  echo ""
  echo "Flags:"
  echo "------"
  echo "--check           To check the status of the Tenable Agent"
  echo "--install         To install the Tenable Agent"
  echo ""
  echo "Examples:"
  echo "---------"
  echo "\'${$0} --local --check\' to check the status of the agent in a local computer"
  echo "\'${$0} --remote --check 192.168.1.1\' to check the status of the agent on a remote computer"
  echo "\'${$0} --remote --check IPList.txt\' to check the status of the agent on a list of IP addresses"
  echo "Check IPList_example.txt to learn about the addressing format"

}

# ==========================================
# Parse Arguments
# ==========================================
parse_arguments() {

    while [[ $# -gt 0 ]]; do

        case "$1" in
            --remote)
                REMOTE=true
                shift 2
                ;;

            --install)
                INSTALL=true
                shift
                ;;

            --addr)
                # Check if argument is a file or an IP address
                shift
                ;;

            --help)
                goHelp
                exit 0
                ;;

            *)
                echo "ERROR: Unknown argument: $1" >&2
                goHelp
                exit 1
                ;;

        esac

    done

}

# ==========================================
# Validate Arguments
# ==========================================

validate_arguments() {

    # Benchmark validation
    if [[ "$LOCAL" == true && "$REMOTE" == true ]]; then
        echo "ERROR: '--local' can not be used with '--remote'." >&2
        exit 1
    fi

    if [[ "$CHECK" == true && "$INSTALL" == true ]]; then
        echo "ERROR: '--check' can not be used with '--install'." >&2
        exit 1
    fi
}

# ==========================================
# Main Program
# ==========================================
main() {
  goBanner
  if [[ "$REMOTE"==true ]]; then
      if [[ "$INSTALL"==true ]]; then
          logger "Remote Installation Service Started"
      else
          logger "Remote Check Service Started"
      fi
  else
      check_permissions
      check_os
      if [[ "$INSTALL"==true ]]; then
          logger "Local Installer Service Started"
          local_install
      else
          logger "Local Check Service Started"
          local_check
      fi
  fi
}

# ==========================================
# Start Here!
# ==========================================
main "$@"