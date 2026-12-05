
param(
    [Parameter(Mandatory = $true)]
    [string]$Username
)

Import-Module ActiveDirectory -ErrorAction Stop

Write-Host ""
Write-Host "==================================" -ForegroundColor Cyan
Write-Host "      ACTIVE DIRECTORY USER INFO" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

try {
    $User = Get-ADUser -Identity $Username -Properties `
        DisplayName,
        EmailAddress,
        Department,
        Title,
        Enabled,
        LockedOut,
        LastLogonDate,
        PasswordLastSet,
        Created

    Write-Host "`n[USER INFORMATION]" -ForegroundColor Yellow

    Write-Host "Username:        $($User.SamAccountName)"
    Write-Host "Full Name:       $($User.DisplayName)"
    Write-Host "Email:           $($User.EmailAddress)"
    Write-Host "Department:      $($User.Department)"
    Write-Host "Job Title:       $($User.Title)"

    Write-Host "`n[ACCOUNT STATUS]" -ForegroundColor Yellow

    if ($User.Enabled) {
        Write-Host "Account:         ENABLED" -ForegroundColor Green
    }
    else {
        Write-Host "Account:         DISABLED" -ForegroundColor Red
    }

    if ($User.LockedOut) {
        Write-Host "Lock Status:     LOCKED" -ForegroundColor Red
    }
    else {
        Write-Host "Lock Status:     NOT LOCKED" -ForegroundColor Green
    }

    Write-Host "`n[ACCOUNT DATES]" -ForegroundColor Yellow

    Write-Host "Created:         $($User.Created)"
    Write-Host "Last Logon:      $($User.LastLogonDate)"
    Write-Host "Password Set:    $($User.PasswordLastSet)"
}
catch {
    Write-Host "[ERROR] User not found or query failed." -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
}

Write-Host "`n==================================" -ForegroundColor Cyan
Write-Host "       SEARCH COMPLETED" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
