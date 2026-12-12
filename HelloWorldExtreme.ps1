<#
.SYNOPSIS
    A simple "Hello, World!" script that logs execution details and duration.

.DESCRIPTION
    This script outputs "Hello, World!" to the console and records the execution 
    details into a uniquely named log file. The log filename automatically 
    includes the script name, the executing user's username, and the execution 
    timestamp. It also measures and logs the total script execution time.

.PARAMETER LogDirectory
    The directory path where the log file will be created. Defaults to the 
    directory where the script is located ($PSScriptRoot).

.EXAMPLE
    .\HelloWorld.ps1
    Runs the script and saves the log file in the same directory as the script.

.EXAMPLE
    .\HelloWorld.ps1 -LogDirectory "C:\Logs"
    Runs the script and saves the log file inside C:\Logs.

.NOTES
    Author: Your Name
    Date:   December 11, 2026
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string]$LogDirectory = $PSScriptRoot
)

# Start measuring execution time
$Stopwatch = [System.Diagnostics.Stopwatch]::StartNew()

# Gather metadata for the log file name
$ScriptName = [System.IO.Path]::GetFileNameWithoutExtension($MyInvocation.MyCommand.Name)
$CurrentUser = $env:USERNAME
$Timestamp = Get-Date -Format "yyyyMMdd_HHmmss"

# Fallback to current working directory if run interactively (e.g., inside ISE/VS Code selection)
if ([string]::IsNullOrEmpty($LogDirectory)) {
    $LogDirectory = (Get-Location).Path
}

# Ensure the log directory exists
if (-not (Test-Path -Path $LogDirectory)) {
    New-Item -ItemType Directory -Path $LogDirectory -Force | Out-Null
}

# Construct the log file path
$LogFileName = "${ScriptName}_${CurrentUser}_${Timestamp}.log"
$LogFilePath = Join-Path -Path $LogDirectory -ChildPath $LogFileName

# Helper function to write to both console and log file
function Write-Log {
    param ([string]$Message)
    $FormattedMessage = "[$(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')] $Message"
    Write-Output $FormattedMessage
    Add-Content -Path $LogFilePath -Value $FormattedMessage
}

# --- Main Script Execution ---
Write-Log "Script started by user: $CurrentUser"
Write-Log "Hello, World!"

# Stop measuring execution time
$Stopwatch.Stop()
$ExecutionTime = $Stopwatch.Elapsed.TotalSeconds

# Output and log the execution time
Write-Log "Script completed in $([math]::Round($ExecutionTime, 4)) seconds."
Write-Output "Log saved to: $LogFilePath"
