import os
import random
import string
import getpass
import socket
from datetime import datetime

def get_user_info():
    """Get current user information similar to PowerShell's Get-User"""
    user_info = {
        'UserName': getpass.getuser(),
        'ComputerName': socket.gethostname(),
        'CurrentDirectory': os.getcwd(),
        'HomeDirectory': os.path.expanduser('~'),
        'OperatingSystem': os.name,
        'Timestamp': datetime.now().strftime('%Y-%m-%d %H:%M:%S')
    }
    return user_info

def generate_random_ps1_filename():
    """Generate a random .ps1 filename"""
    random_part = ''.join(random.choices(string.ascii_letters + string.digits, k=8))
    return f"UserInfo_{random_part}.ps1"

def create_ps1_content(user_info):
    """Create PowerShell script content with user information"""
    ps1_content = f"""# User Information Script
# Generated on: {user_info['Timestamp']}

$userInfo = @{{
    UserName = '{user_info['UserName']}'
    ComputerName = '{user_info['ComputerName']}'
    CurrentDirectory = '{user_info['CurrentDirectory']}'
    HomeDirectory = '{user_info['HomeDirectory']}'
    OperatingSystem = '{user_info['OperatingSystem']}'
    Timestamp = '{user_info['Timestamp']}'
}}

Write-Host "User Information:"
Write-Host "------------------"
Write-Host "Username: $($userInfo.UserName)"
Write-Host "Computer: $($userInfo.ComputerName)"
Write-Host "Current Directory: $($userInfo.CurrentDirectory)"
Write-Host "Home Directory: $($userInfo.HomeDirectory)"
Write-Host "OS: $($userInfo.OperatingSystem)"
Write-Host "Generated: $($userInfo.Timestamp)"
"""
    return ps1_content

def main():
    # Get user information
    user_info = get_user_info()
    
    # Generate random filename
    random_filename = generate_random_ps1_filename()
    
    # Create PowerShell script content
    ps1_content = create_ps1_content(user_info)
    
    # Write to the randomly named .ps1 file
    with open(random_filename, 'w') as f:
        f.write(ps1_content)
    
    print(f"PowerShell script with user information saved to: {random_filename}")
    print(f"User Info:")
    for key, value in user_info.items():
        print(f"  {key}: {value}")

if __name__ == "__main__":
    main()