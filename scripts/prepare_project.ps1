param(
  [Parameter(Mandatory=$true)][string]$ProjectName,
  [string]$Root = ".\projects"
)
$ErrorActionPreference = "Stop"
$name = ($ProjectName -replace '[<>:"/\\|?*]', '_').Trim()
if ([string]::IsNullOrWhiteSpace($name)) { throw "ProjectName is required." }
$project = Join-Path $Root $name
$folders = @("01_research","02_planning","03_script","04_voice","05_sound","06_images","07_ai_video","08_edit","09_render","10_delivery")
New-Item -ItemType Directory -Force -Path $project | Out-Null
foreach ($folder in $folders) { New-Item -ItemType Directory -Force -Path (Join-Path $project $folder) | Out-Null }
@"
Project: $name
Created: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
Canvas: 9:16 / 1080x1920 / 30fps
Status: planning
"@ | Set-Content -Encoding UTF8 (Join-Path $project "PROJECT.txt")
Write-Host "Created project structure: $project"
