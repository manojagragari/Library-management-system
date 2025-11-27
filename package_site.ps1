# package_site.ps1
# Creates a 'site' folder and copies the main HTML files into it.
$source = Split-Path -Parent $MyInvocation.MyCommand.Definition
$target = Join-Path $source 'site'
if (-Not (Test-Path $target)) { New-Item -ItemType Directory -Path $target | Out-Null }

# List of html files to include
$files = @('index.html','mamta.html','manish.html','manoj.html','mummy.html','papa.html','rahul.html','sandhya.html')

foreach ($f in $files) {
    $src = Join-Path $source $f
    if (Test-Path $src) { Copy-Item -Path $src -Destination $target -Force }
    else { Write-Host "Warning: $f not found in $source" -ForegroundColor Yellow }
}

Write-Host "Site package ready at: $target" -ForegroundColor Green
