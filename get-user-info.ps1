# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = Get-User

# Alternative way to get current user information
$userName = $env:USERNAME
$computerName = $env:COMPUTERNAME
$currentUser = [System.Security.Principal.WindowsIdentity]::GetCurrent().Name

# Create a hashtable with user information
$userInfo = @{
    UserName = $userName
    ComputerName = $computerName
    CurrentUser = $currentUser
    UserPrincipal = [System.Security.Principal.WindowsIdentity]::GetCurrent().User.Value
    Groups = (Get-LocalGroupMember -Member $userName | Select-Object -ExpandProperty Group)
}

# Convert user info to PowerShell code that recreates the same data
$userInfoString = "`$userInfo = @{`n"
$userInfoString += "    UserName = '$($userInfo.UserName)';`n"
$userInfoString += "    ComputerName = '$($userInfo.ComputerName)';`n"
$userInfoString += "    CurrentUser = '$($userInfo.CurrentUser)';`n"
$userInfoString += "    UserPrincipal = '$($userInfo.UserPrincipal)';`n"
$userInfoString += "    Groups = @(`n"
foreach ($group in $userInfo.Groups) {
    $userInfoString += "        '$group',`n"
}
$userInfoString += "    )`n"
$userInfoString += "}"

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 10000) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information saved to: $randomFileName"
Write-Host "User Info:"
Write-Host "  Username: $($userInfo.UserName)"
Write-Host "  Computer: $($userInfo.ComputerName)"
Write-Host "  Current User: $($userInfo.CurrentUser)"