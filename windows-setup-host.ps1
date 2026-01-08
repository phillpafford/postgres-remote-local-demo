# Windows PowerShell Script to add host entry
$hostsPath = "$env:windir\System32\drivers\etc\hosts"
$hostname = "fake-remote-db.local"
$ip = "127.0.0.1"
$entry = "$ip $hostname"

# Check if the hostname is already in the hosts file
if (-not (Select-String -Path $hostsPath -Pattern $hostname)) {
    Write-Host "Checking for Administrator permissions..."
    
    # Check if running as Admin
    $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")
    
    if (-not $isAdmin) {
        Write-Host "Relaunching as Administrator to update hosts file..."
        Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$PSCommandPath`""
        exit
    }

    Add-Content -Path $hostsPath -Value $entry
    Write-Host "Added '$hostname' pointing to $ip."
} else {
    Write-Host "Hostname '$hostname' already exists in hosts file."
}