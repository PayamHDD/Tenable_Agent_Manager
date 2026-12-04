local_check() {
    check_os
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Service)
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Status)
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Link_Status)
    write_log $(echo "Agent Service Status: ";$CHK_Linked_To)
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Manager)
    write_log $(echo "Agent Service Status: ";$CHK_SE_Status)
    write_log $(echo "Agent Service Status: ";$CHK_FW_Status)
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Net_To_Manager)
    write_log $(echo "Agent Service Status: ";$CHK_Agent_Net_To_Child)




}

local_install() {
    check_os

}