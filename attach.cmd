@echo off
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$path = [Environment]::GetEnvironmentVariable('Path','User');" ^
  "$target = [Environment]::GetEnvironmentVariable('USERPROFILE','User') + '\\bin';" ^
  "if (-not $path) { $path = '' }" ^
  "if ($path.Split(';') -notcontains $target) { [Environment]::SetEnvironmentVariable('Path', ($path.TrimEnd(';') + ';' + $target).Trim(';'), 'User'); Write-Host 'Added to user PATH:' $target } else { Write-Host 'Already on user PATH:' $target }"
