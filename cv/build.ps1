# Compila os dois CVs localmente (MiKTeX). Com cv/private.tex presente, sai a versao completa (com telefone).
# Uso: .\build.ps1          -> cv-pt.pdf e cv-en.pdf nesta pasta (ignorados pelo git)
#      .\build.ps1 -Open    -> idem e abre os PDFs
param([switch]$Open)

# 'Continue' (e nao 'Stop'): no PowerShell 5.1 o aviso do MiKTeX no stderr viraria erro fatal.
# O resultado de cada compilacao e checado pelo $LASTEXITCODE.
$ErrorActionPreference = 'Continue'
Push-Location $PSScriptRoot
try {
    if (-not (Test-Path 'private.tex')) { Write-Warning 'private.tex nao encontrado: o PDF sai sem telefone (veja private.example.tex).' }
    foreach ($name in 'cv-pt', 'cv-en') {
        # duas passadas para os links e referencias assentarem
        for ($i = 0; $i -lt 2; $i++) {
            & pdflatex -interaction=nonstopmode -halt-on-error "$name.tex" 2>&1 | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "pdflatex falhou em $name.tex (veja $name.log)" }
        }
        $pages = (Select-String -Path "$name.log" -Pattern 'Output written on .*\((\d+) page').Matches[0].Groups[1].Value
        if ($pages -ne '1') { Write-Warning "$name.pdf tem $pages paginas (o CI exige 1)" } else { Write-Host "$name.pdf ok (1 pagina)" }
        if ($Open) { Invoke-Item "$name.pdf" }
    }
}
finally { Pop-Location }
