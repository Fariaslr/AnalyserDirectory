<#
.SYNOPSIS
    Analisa o tamanho das pastas em um diretório específico.
.DESCRIPTION
    Este script varre o diretório informado (padrão C:\), calcula o tamanho 
    de cada subpasta ignorando erros de acesso e exibe o resultado ordenado.
#>

# Define o caminho padrão como C:\ se o usuário não informar outro
$Path = "C:\"

Write-Host "==================================================" -ForegroundColor Green
Write-Host " Começando análise de disco em: $Path" -ForegroundColor Green
Write-Host " (Isso pode levar alguns minutos...) " -ForegroundColor Yellow
Write-Host "==================================================" -ForegroundColor Green

Get-ChildItem $Path -Directory | ForEach-Object {
    $Folder = $_.FullName
    Write-Host "Analisando subpasta: $Folder..." -ForegroundColor Cyan
    
    # Calcula o tamanho ignorando arquivos bloqueados pelo sistema
    $size = (Get-ChildItem $Folder -Recurse -File -ErrorAction SilentlyContinue | Measure-Object -Property Length -Sum).Sum
    
    if ($size -ne $null) {
        [PSCustomObject]@{
            "Folder Name" = $_.Name
            "Size (GB)"   = [math]::round(($size / 1GB), 2)
            "Full Path"   = $Folder
        }
    }
} | Sort-Object "Size (GB)" -Descending | Format-Table -AutoSize
