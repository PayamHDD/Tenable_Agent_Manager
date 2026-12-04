local_check() {
    check_os
    write_log $(echo "Agent Service Status: ";eval $CHK_Agent_Service)
    write_log $(echo "Agent Status: ";eval $CHK_Agent_Status)
    write_log $(echo "Agent Link Status: ";eval $CHK_Agent_Link_Status)
    write_log $(echo "Agent Linked to: ";eval $CHK_Linked_To)
    write_log $(echo "Agent Manager: ";eval $CHK_Agent_Manager)
    write_log $(echo "System SELinux Status: ";eval $CHK_SE_Status)
    write_log $(echo "System Firewalld Status: ";eval $CHK_FW_Status)
    write_log $(echo "Connection to Manager $(eval $CHK_Agent_Manager): ";eval $CHK_Agent_Net_To_Manager)
    write_log $(echo "Connection to Child $(eval $CHK_Agent_Manager): ";eval $CHK_Agent_Net_To_Child)




}

local_install() {
    check_os

}