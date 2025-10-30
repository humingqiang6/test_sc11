# PowerShell Script for Process List

This repository contains a PowerShell script that retrieves the list of running processes and saves it to a file with a random name.

## File Description

- `get_processes.ps1`: A PowerShell script that:
  - Gets the list of all running processes
  - Generates a random filename
  - Saves the process list to the randomly named file
  - Outputs the name of the created file

## Usage

Run the script in PowerShell:
```powershell
.\get_processes.ps1
```

The script will create a text file with a random name in the current directory containing the process list.