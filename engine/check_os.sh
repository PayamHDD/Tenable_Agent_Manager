# ==========================================
# Check Operating System
# ==========================================

check_os() {
 if [[ ! -f /etc/os-release ]]; then
    echo "ERROR: Cannot identify operating system."
    return 1
 fi
 source /etc/os-release

    case "$ID" in
        ol)
            PKG_MANAGER="rpm"
            INSTALLER="rpm -uvh"
            OS_FAMILY="rhel"
            OS_NAME="Oracle Linux"
            ;;

        rhel)
            PKG_MANAGER="rpm"
            INSTALLER="rpm -uvh"
            OS_FAMILY="rhel"
            OS_NAME="Red Hat Enterprise Linux"
            ;;

        rocky)
            PKG_MANAGER="rpm"
            INSTALLER="rpm -uvh"
            OS_FAMILY="rhel"
            OS_NAME="Rocky Linux"
            ;;

        almalinux)
            PKG_MANAGER="rpm"
            INSTALLER="rpm -uvh"
            OS_FAMILY="rhel"
            OS_NAME="AlmaLinux"
            ;;

        ubuntu)
            PKG_MANAGER="dpkg"
            INSTALLER="dpkg -i"
            OS_FAMILY="debian"
            OS_NAME="Ubuntu"
            ;;

        debian)
            PKG_MANAGER="dpkg"
            INSTALLER="dpkg -i"
            OS_FAMILY="debian"
            OS_NAME="Debian"
            ;;

        *)
            OS_FAMILY="unknown"
            OS_NAME="$PRETTY_NAME"
            return 1
            ;;
    esac

    echo "OS: $OS_NAME"
    echo "Family: $OS_FAMILY"
    echo "Version: $VERSION_ID"   
    return 0
}