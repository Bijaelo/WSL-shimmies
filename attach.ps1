$path = [Environment]::GetEnvironmentVariable('Path', 'User')
$target = [Environment]::GetEnvironmentVariable('USERPROFILE', 'User') + '\bin'

if (-not $path) { $path = '' }

if ($path.Split(';') -notcontains $target) {
  $newPath = ($path.TrimEnd(';') + ';' + $target).Trim(';')
  [Environment]::SetEnvironmentVariable('Path', $newPath, 'User')
  Write-Host "Added to user PATH: $target"
} else {
  Write-Host "Already on user PATH: $target"
}
