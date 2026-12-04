$ErrorActionPreference = "Stop"

$folders = @(

@{
  Path = "C:\CompanyData\HR"
  Group = "DELL\GG-HR-USERS"
},
@{
  Path = "C:\CompanyData\Finance"
  Group = "DELL\GG-FINANCE-USERS"
}
)

foreach ($folder in $folders){
  if (-not (Test-Path $folder.Path)) {
      throw "Folder not found: $($folder.Path)"
  }
}

foreach ($folder in $folders){
  $path = $folder.Path
  $departmentGroup = $folder.Group

  Write-Host "Configuring $path ..." -ForegroundColor Cyan

  & icacls $path /inheritance:r

  if ($LASTEXITCODE -ne 0){
    throw "Failed to disabled inhertance on $path"
  }

  & icacls $path /grant;r
    "SYSTEM: (OI)(CI)F"
    "*S-1-5-32-544:(OI)(CI)F"
    "${departmentGroup}:(OI)(CI)M"
    "DELL\GG-IT-ADMINS:(OI)(CI)F"

  if ($LASTEXITCODE -ne 0){
    throw "Failed to apply permission on $path"
  }
  Write-Host "Permission configured: $path" -ForegroundColor Green
  
}

Write-Host "RBAC configuration completed." -foregroundColor Green

















