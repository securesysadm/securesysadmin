<#
.SYNOPSIS
    A simple script to demonstrate more precise of script execution.

.DESCRIPTION
    This script measures the script execution time using the [System.Diagnostics.Stopwatch]::StartNew()
    function, which provides a more accurate measurement of elapsed time.
    - Higher Precision: The Stopwatch class provides a higher resolution timer than the Get-Date method, allowing for more accurate timing of script execution.
    - Immune to System Clock Changes: Stopwatch is not affected by changes to the system clock, making it more reliable for measuring elapsed time.
    - Cleaner Code and Control: Using Stopwatch allows for cleaner code and better control over timing, as it provides methods to start, stop, and reset the timer.
    • Use Stopwatch whenever you want to measure duration or benchmark performance.
    • Use Get-Date when you need to record when an event happened (such as timestamps in your log entries or filenames).

.NOTES
    Author: SecureSysAdmin
    Date:   December 11, 2026
#>

$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()
write-host "Pausing for 5 seconds..."
start-sleep -seconds 5
$Stopwatch.Stop()
write-host "Script execution time: $($Stopwatch.Elapsed.TotalSeconds) seconds"