
# SysAdmin Toolkit
# System Information Collector

Write-Host "===================================" -ForegroundColor Cyan
Write-Host "       SYSTEM INFORMATION" -ForegroundColor Cyan
Write-Host "===================================" -ForegroundColor Cyan

$Computer = Get-CimInstance Win32_ComputerSystem
$OS = Get-CimInstance Win32_OperatingSystem
$CPU = Get-CimInstance Win32_Processor | Select-Object -First 1

Write-Host "`n[COMPUTER]" -ForegroundColor Yellow
Write-Host "Hostname: $($Computer.Name)"
Write-Host "Manufacturer: $($Computer.Manufacturer)"
Write-Host "Model: $($Computer.Model)"

Write-Host "`n[OPERATING SYSTEM]" -ForegroundColor Yellow
Write-Host "OS: $($OS.Caption)"
Write-Host "Version: $($OS.Version)"
Write-Host "Build: $($OS.BuildNumber)"

Write-Host "`n[CPU]" -ForegroundColor Yellow
Write-Host "Processor: $($CPU.Name)"
Write-Host "Cores: $($CPU.NumberOfCores)"

Write-Host "`n[RAM]" -ForegroundColor Yellow
$RAM = [math]::Round($Computer.TotalPhysicalMemory / 1GB, 2)
Write-Host "Total RAM: $RAM GB"

Write-Host "`n[DISKS]" -ForegroundColor Yellow
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
ForEach-Object {
    $Free = [math]::Round($_.FreeSpace / 1GB, 2)
    $Size = [math]::Round($_.Size / 1GB, 2)
    Write-Host "$($_.DeviceID) Total: $Size GB | Free: $Free GB"
}

Write-Host "`n[NETWORK]" -ForegroundColor Yellow
Get-NetIPConfiguration |
Where-Object { $_.IPv4Address } |
ForEach-Object {
    Write-Host "Interface: $($_.InterfaceAlias)"
    Write-Host "IP: $($_.IPv4Address.IPAddress)"
    Write-Host "Gateway: $($_.IPv4DefaultGateway.NextHop)"
    Write-Host "DNS: $($_.DNSServer.ServerAddresses -join ', ')"
}

Write-Host "`n[UPTIME]" -ForegroundColor Yellow
$Uptime = (Get-Date) - $OS.LastBootUpTime
Write-Host "Days: $($Uptime.Days)"
Write-Host "Hours: $($Uptime.Hours)"

Write-Host "`n===================================" -ForegroundColor Green
Write-Host "       COLLECTION COMPLETED" -ForegroundColor Green
Write-Host "===================================" -ForegroundColor Green
