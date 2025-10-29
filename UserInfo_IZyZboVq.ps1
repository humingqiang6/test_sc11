# User Information Script
# Generated on: 2025-10-29 09:30:10

$userInfo = @{
    UserName = 'root'
    ComputerName = 'c-6901de6e-0160e5df-8fe463c999b7'
    CurrentDirectory = '/workspace'
    HomeDirectory = '/root'
    OperatingSystem = 'posix'
    Timestamp = '2025-10-29 09:30:10'
}

Write-Host "User Information:"
Write-Host "------------------"
Write-Host "Username: $($userInfo.UserName)"
Write-Host "Computer: $($userInfo.ComputerName)"
Write-Host "Current Directory: $($userInfo.CurrentDirectory)"
Write-Host "Home Directory: $($userInfo.HomeDirectory)"
Write-Host "OS: $($userInfo.OperatingSystem)"
Write-Host "Generated: $($userInfo.Timestamp)"
