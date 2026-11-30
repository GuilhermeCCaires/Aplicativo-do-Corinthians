@echo off
REM Alternativa ao F5: de dois cliques para preparar e abrir no Chrome.
cd /d "%~dp0"
call preparar.bat
if errorlevel 1 (
  echo [ERRO] Copie a mensagem acima e envie para correcao.
  pause
  exit /b 1
)
echo Login admin: admin@corinthians.com / admin123
call flutter run -d chrome --web-port 8080
pause
