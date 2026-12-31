param(
    [string]$Path = $PSScriptRoot,
    [string]$Out = (Join-Path $PSScriptRoot "joined")
)
$ErrorActionPreference = "Stop"
New-Item -ItemType Directory -Force -Path $Out | Out-Null

# Группируем тома вида "name.ext.001", "name.ext.002", ...
$groups = Get-ChildItem -LiteralPath $Path -File |
    Where-Object { $_.Name -match '^(.+)\.(\d{3})$' } |
    ForEach-Object { [pscustomobject]@{ Name = $Matches[1]; Part = [int]$Matches[2]; File = $_ } } |
    Group-Object Name

foreach ($g in $groups) {
    $parts = $g.Group | Sort-Object Part
    if ($parts[0].Part -ne 1) { Write-Warning "Пропуск $($g.Name): нет .001"; continue }
    $target = Join-Path $Out $g.Name
    $out = [System.IO.File]::Create($target)
    try {
        foreach ($p in $parts) {
            $in = [System.IO.File]::OpenRead($p.File.FullName)
            try { $in.CopyTo($out) } finally { $in.Dispose() }
        }
    } finally { $out.Dispose() }
    Write-Output ("Собрано: {0} ({1} томов)" -f $g.Name, $parts.Count)
}
