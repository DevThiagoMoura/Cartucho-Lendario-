# Importa banco\dados.sql para o MySQL desta máquina.
# ANTES, as tabelas precisam existir:  dotnet ef database update --project CartuchoLendario
# ATENÇÃO: apaga os fornecedores, videogames e jogos que já estão no banco desta máquina
# e coloca no lugar os que estão no arquivo.
#
# Uso (na pasta do projeto):
#   powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1
#   powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1 -Senha "minhasenha"
#   powershell -ExecutionPolicy Bypass -File banco\importar-dados.ps1 -SoLimpar   (deixa o banco vazio)

param(
    [string]$Usuario = "root",
    [string]$Senha = "root",
    [string]$Banco = "cartucho_lendario",
    [switch]$SoLimpar
)

function Find-MySqlTool([string]$Nome) {
    $cmd = Get-Command $Nome -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $achado = Get-ChildItem "C:\Program Files\MySQL\MySQL Server*\bin\$Nome" -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending | Select-Object -First 1
    if ($achado) { return $achado.FullName }
    throw "Não encontrei o $Nome. Confira se o MySQL Server está instalado em C:\Program Files\MySQL."
}

$mysql = Find-MySqlTool "mysql.exe"
$arquivo = Join-Path $PSScriptRoot "dados.sql"

if (-not $SoLimpar -and -not (Test-Path $arquivo)) {
    Write-Host "Arquivo $arquivo não encontrado." -ForegroundColor Red
    exit 1
}

# A senha vai por variável de ambiente para o MySQL não mostrar aviso de segurança.
$env:MYSQL_PWD = $Senha

try {
    # 1) Confere se as tabelas existem (criadas pela migration).
    & $mysql "--user=$Usuario" -e "SELECT 1 FROM jogos LIMIT 1" $Banco *> $null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "O banco '$Banco' ou as tabelas não existem (ou a senha está errada)." -ForegroundColor Red
        Write-Host "Rode primeiro:  dotnet ef database update --project CartuchoLendario"
        exit 1
    }

    # 2) Esvazia as três tabelas (e zera o auto_increment).
    & $mysql "--user=$Usuario" -e "SET FOREIGN_KEY_CHECKS=0; TRUNCATE TABLE jogos; TRUNCATE TABLE videogames; TRUNCATE TABLE fornecedores; SET FOREIGN_KEY_CHECKS=1;" $Banco
    if ($LASTEXITCODE -ne 0) { Write-Host "Falha ao limpar as tabelas." -ForegroundColor Red; exit 1 }

    if ($SoLimpar) {
        Write-Host "Banco '$Banco' esvaziado." -ForegroundColor Green
        exit 0
    }

    # 3) Executa o arquivo dados.sql (os INSERTs).
    $processo = Start-Process -FilePath $mysql `
        -ArgumentList "--user=$Usuario", "--default-character-set=utf8mb4", $Banco `
        -RedirectStandardInput $arquivo -NoNewWindow -Wait -PassThru
    if ($processo.ExitCode -ne 0) { Write-Host "Falha ao importar o arquivo." -ForegroundColor Red; exit 1 }

    # 4) Mostra quantos registros entraram.
    & $mysql "--user=$Usuario" -e "SELECT (SELECT COUNT(*) FROM fornecedores) AS fornecedores, (SELECT COUNT(*) FROM videogames) AS videogames, (SELECT COUNT(*) FROM jogos) AS jogos;" $Banco
    Write-Host "Dados importados em '$Banco'." -ForegroundColor Green
}
finally {
    Remove-Item Env:MYSQL_PWD -ErrorAction SilentlyContinue
}
