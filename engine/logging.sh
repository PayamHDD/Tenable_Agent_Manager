# ==========================================
# Logger
# ==========================================

LOG_FILE="$LOG_DIR/$(date +'%Y_%m_%d_%H').log"

if [[ ! -d "$LOG_DIR" ]]; then
    mkdir -p "$LOG_DIR" || {
        echo "ERROR: Cannot create log directory."
        return 1
    }
fi

touch "$LOG_FILE" || {
    echo "ERROR: Cannot create log file."
    return 1
}

write_log() {
    local MSG="$@"
    printf '[%s] %s\n' "$(date +'%Y-%m-%d %H:%M:%S')" "$MSG" >> "$LOG_FILE"
}