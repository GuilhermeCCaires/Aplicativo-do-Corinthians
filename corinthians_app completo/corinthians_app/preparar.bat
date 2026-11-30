@echo off
REM ============================================================
REM  Prepara o projeto para rodar no Chrome.
REM  E chamado automaticamente pelo F5 do VS Code (tasks.json).
REM  So faz o trabalho pesado na primeira vez.
REM ============================================================
cd /d "%~dp0"

where flutter >nul 2>nul
if errorlevel 1 (
  echo [ERRO] Flutter nao encontrado. Instale o Flutter SDK e adicione ao PATH.
  exit /b 1
)

REM Evita o erro "Building with plugins requires symlink support"
call flutter config --no-enable-windows-desktop >nul
if exist windows rmdir /s /q windows
if exist linux rmdir /s /q linux

if not exist web\index.html (
  echo Gerando pastas de plataforma web e android...
  call flutter create --platforms=web,android .
  if errorlevel 1 exit /b 1
)

if not exist .dart_tool\package_config.json (
  echo Baixando dependencias...
  call flutter pub get
  if errorlevel 1 exit /b 1
)

if not exist web\sqlite3.wasm (
  echo Preparando o banco SQLite para o navegador...
  call dart run sqflite_common_ffi_web:setup
  if errorlevel 1 exit /b 1
)

echo Projeto pronto. Abrindo no Chrome...
exit /b 0
