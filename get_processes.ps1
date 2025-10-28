# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Получаем список процессов
$processes = Get-Process

# Генерируем случайное имя файла
$randomFileName = [System.IO.Path]::GetRandomFileName() + ".txt"

# Сохраняем список процессов в файл
$processes | Out-File -FilePath $randomFileName

Write-Output "Список процессов сохранен в файл: $randomFileName"