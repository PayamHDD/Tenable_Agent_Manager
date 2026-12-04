local_check() {
    check_os
    logger $(echo "Agent Service Status: ";$CHK_Agent_Service)

}

local_install() {
    check_os

}