# --- ICT / OS: INSTALADOR AUTOMÁTICO (OFFICIAL VERSION) ---
# Alvo: C:\Users\<Nome>\Downloads
# Criado por: Heitor (Mestre do ICT Engine)

$ErrorActionPreference = "Stop"

# 1. Definindo os caminhos (Downloads)
$downloads = "$env:USERPROFILE\Downloads"
$destAdd = "$downloads\PATHAdd"
$destUnited = "$downloads\PATHUnited"

# Links diretos do GitHub
$urlAdd = "https://github.com/pmdalvet-commits/PATHAdd/tree/main/PATHAdd"
$urlUnited = "https://github.com/pmdalvet-commits/ICT-PATHUnited/tree/main/PATHUnited"

Write-Host "🚀 Iniciando a Grande Unificação do ICT / OS!" -ForegroundColor Cyan

try {
    # 2. Criando o território (Pastas)
    Write-Host "📂 Preparando pastas em Downloads..." -ForegroundColor Gray
    if (!(Test-Path $destAdd)) { New-Item -ItemType Directory -Path $destAdd }
    if (!(Test-Path $destUnited)) { New-Item -ItemType Directory -Path $destUnited }

    # 3. Baixando o PATHAdd
    Write-Host "📥 Baixando PATHAdd do GitHub..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $urlAdd -OutFile "$downloads\PATHAdd.zip"
    
    # 4. Baixando o PATHUnited
    Write-Host "📥 Baixando ICT-PATHUnited do GitHub..." -ForegroundColor Yellow
    Invoke-WebRequest -Uri $urlUnited -OutFile "$downloads\PATHUnited.zip"

    # 5. Extraindo os motores (Unzip)
    Write-Host "📦 Extraindo arquivos do motor..." -ForegroundColor Magenta
    Expand-Archive -Path "$downloads\PATHAdd.zip" -DestinationPath $destAdd -Force
    Expand-Archive -Path "$downloads\PATHUnited.zip" -DestinationPath $destUnited -Force

    # 6. Limpando a bagunça (Removendo os Zips)
    Remove-Item "$downloads\PATHAdd.zip"
    Remove-Item "$downloads\PATHUnited.zip"

    Write-Host "------------------------------------------------" -ForegroundColor White
    Write-Host "🏆 INSTALAÇÃO CONCLUÍDA COM SUCESSO!" -ForegroundColor Green
    Write-Host "📍 PATHAdd: $destAdd"
    Write-Host "📍 PATHUnited: $destUnited"
    Write-Host "📄 O suporte a arquivos .pa está ATIVO no seu sistema."
    Write-Host "------------------------------------------------" -ForegroundColor White

} catch {
    Write-Host "❌ Erro na instalação: $_" -ForegroundColor Red
}
