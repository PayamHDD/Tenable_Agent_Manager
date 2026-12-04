local_check() {
    check_os
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Service)
    write_log $(echo "Agent Status: ";$CHK_Agent_Status)
    write_log $(echo "Agent Link Status: ";$CHK_Agent_Link_Status)
    write_log $(echo "Agent Linked to: ";$CHK_Linked_To)
    write_log $(echo "Agent Manager: ";$CHK_Agent_Manager)
    write_log $(echo "System SELinux Status: ";$CHK_SE_Status)
    write_log $(echo "System Firewalld Status: ";$CHK_FW_Status)
    write_log $(echo "Connection to Manager: ";$CHK_Agent_Net_To_Manager)
    write_log $(echo "Connection to Child: ";$CHK_Agent_Net_To_Child)




}

local_install() {
    check_os

}