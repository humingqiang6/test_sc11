# PowerShell script to get a list of processes and save to a file with a random name

# Get the list of processes
$processes = Get-Process

# Generate a random filename
$randomName = "processes_" + (Get-Random -Maximum 99999) + ".txt"
$filePath = Join-Path $PSScriptRoot $randomName

# Export the processes to the file
$processes | Out-File -FilePath $filePath -Encoding UTF8

Write-Host "Process list saved to: $filePath"