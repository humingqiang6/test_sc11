# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-WmiObject -Class Win32_ComputerSystem | Select-Object Username
$currentUser = $userInfo.Username

# Get additional user details
$userDetails = Get-LocalUser -Name ([System.Security.Principal.WindowsIdentity]::GetCurrent().Name.Split('\')[1])

# Create a hashtable with user information
$userData = @{
    "Username" = $currentUser
    "Name" = $userDetails.Name
    "Enabled" = $userDetails.Enabled
    "AccountExpires" = $userDetails.AccountExpires
    "PasswordLastSet" = $userDetails.PasswordLastSet
    "LastLogon" = $userDetails.LastLogon
    "Description" = $userDetails.Description
    "FullName" = (Get-WmiObject -Query "SELECT FullName FROM Win32_UserAccount WHERE Name = '$([System.Security.Principal.WindowsIdentity]::GetCurrent().Name.Split('\')[1])'").FullName
}

# Generate a random filename
$randomFileName = "UserInfo_" + (Get-Random -Maximum 99999) + ".ps1"

# Convert user data to PowerShell hashtable string format
$userDataString = "@{`n"
foreach ($key in $userData.Keys) {
    if ($userData[$key] -ne $null) {
        $userDataString += "    '$key' = '$($userData[$key])'`n"
    } else {
        $userDataString += "    '$key' = ''`n"
    }
}
$userDataString += "}"

# Save the user data to the randomly named file
$userDataString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "User: $currentUser"