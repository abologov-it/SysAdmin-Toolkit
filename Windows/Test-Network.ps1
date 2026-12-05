
param(
    [Parameter(Mandatory = $true)]
    [string]$Target,

    [int[]]$Ports = @(53, 80, 443, 3389)
)

Write-Host ""
Write-Host "==================================" -ForegroundColor Cyan
Write-Host "       NETWORK DIAGNOSTICS" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

Write-Host "`nTarget: $Target" -ForegroundColor Yellow

# 1. DNS CHECK
Write-Host "`n[DNS CHECK]" -ForegroundColor Yellow

try {
    $DNS = Resolve-DnsName -Name $Target -ErrorAction Stop
    Write-Host "[OK] DNS resolution successful" -ForegroundColor Green

    $DNS | Where-Object Type -eq "A" |
        ForEach-Object {
            Write-Host "IPv4: $($_.IPAddress)"
        }
}
catch {
    Write-Host "[FAIL] DNS resolution failed" -ForegroundColor Red
}

# 2. PING CHECK
Write-Host "`n[PING CHECK]" -ForegroundColor Yellow

$Ping = Test-Connection -ComputerName $Target -Count 2 -Quiet

if ($Ping) {
    Write-Host "[OK] Host responds to Ping" -ForegroundColor Green
}
else {
    Write-Host "[FAIL] No Ping response" -ForegroundColor Red
}

# 3. TCP PORT CHECK
Write-Host "`n[TCP PORT CHECK]" -ForegroundColor Yellow

foreach ($Port in $Ports) {

    $Result = Test-NetConnection `
        -ComputerName $Target `
        -Port $Port `
        -InformationLevel Quiet `
        -WarningAction SilentlyContinue

    if ($Result) {
        Write-Host "[OK] Port $Port is OPEN" -ForegroundColor Green
    }
    else {
        Write-Host "[FAIL] Port $Port is CLOSED or unreachable" -ForegroundColor Red
    }
}

Write-Host "`n==================================" -ForegroundColor Cyan
Write-Host "       DIAGNOSTICS COMPLETED" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
