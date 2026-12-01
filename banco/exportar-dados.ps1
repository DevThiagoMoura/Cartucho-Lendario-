# Exporta os DADOS do banco (fornecedores, videogames e jogos) para banco\dados.sql.
# As TABELAS não vão no arquivo: quem cria as tabelas é a migration do EF Core.
#
# Uso (na pasta do projeto):
#   powershell -ExecutionPolicy Bypass -File banco\exportar-dados.ps1
#   powershell -ExecutionPolicy Bypass -File banco\exportar-dados.ps1 -Senha "minhasenha"

param(
    [string]$Usuario = "root",
    [string]$Senha = "root",
    [string]$Banco = "cartucho_lendario"
)

function Find-MySqlTool([string]$Nome) {
    $cmd = Get-Command $Nome -ErrorAction SilentlyContinue
    if ($cmd) { return $cmd.Source }
    $achado = Get-ChildItem "C:\Program Files\MySQL\MySQL Server*\bin\$Nome" -ErrorAction SilentlyContinue |
        Sort-Object FullName -Descending | Select-Object -First 1
    if ($achado) { return $achado.FullName }
    throw "Não encontrei o $Nome. Confira se o MySQL Server está instalado em C:\Program Files\MySQL."
}

$mysqldump = Find-MySqlTool "mysqldump.exe"
$arquivo = Join-Path $PSScriptRoot "dados.sql"

# A senha vai por variável de ambiente para o MySQL não mostrar aviso de segurança.
$env:MYSQL_PWD = $Senha

& $mysqldump "--user=$Usuario" "--default-character-set=utf8mb4" `
    --no-create-info --skip-triggers --complete-insert --skip-extended-insert --no-tablespaces `
    "--result-file=$arquivo" $Banco fornecedores videogames jogos

$codigo = $LASTEXITCODE
Remove-Item Env:MYSQL_PWD -ErrorAction SilentlyContinue

if ($codigo -ne 0) {
    Write-Host "Falha ao exportar. Confira usuário, senha e se o banco '$Banco' existe." -ForegroundColor Red
    exit 1
}

Write-Host "Dados exportados para $arquivo" -ForegroundColor Green
Write-Host "Agora suba o arquivo para o GitHub (git add banco/dados.sql, commit e push) ou envie para o grupo."
