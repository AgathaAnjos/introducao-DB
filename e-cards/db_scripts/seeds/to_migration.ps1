# ps1 => extensão do windows para execução de PowerShell
# pegar o diretório atual
$scriptDirectory = Split-Path $MyInvocation.MyCommand.Definition -Parent

# arquivo saída com todos sql
$outputFile = Join-Path -Path $scriptDirectory -ChildPath "migration.sql"

# verifica se o arquivo já existe, se existir deleta
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

#pega conteúdo dos arquivos
$sqlFiles = Get-ChildItem -Path $scriptDirectory -Filter *.sql -File | Sort-Object Name

# concatena arquivos
foreach($file in $sqlFiles){
    Get-Content $file.FullName | Out-File -Append -FilePath $outputFile
    "GO" | Out-File -Append -FilePath -$outputFile
}

write-host "Todos os arquivos foram combinados em $outputFile"

# para usar => botão direito no arquivo + abrir terminal integrado + enter