<#
.SYNOPSIS
    A simple script to demonstrate timing of script execution.

.DESCRIPTION
    This script outputs the script execution time using a start and end variable.

.NOTES
    Author: SecureSysAdmin
    Date:   December 11, 2026
#>

$myStart = get-date
write-host "Pausing for 5 seconds..."
start-sleep -seconds 5
$myEnd = get-date
write-host "Script execution time: $(($myEnd - $myStart).TotalSeconds) seconds"