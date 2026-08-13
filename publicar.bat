@echo off
setlocal
cd /d "%~dp0"

echo ==========================================
echo   Publicar atualizacao - lc-tributacao
echo ==========================================
echo.

REM Mensagem do commit: usa o argumento entre aspas, ou pergunta, ou usa um padrao.
set "msg=%~1"
if "%msg%"=="" set /p "msg=Mensagem do commit (Enter = padrao): "
if "%msg%"=="" set "msg=update: atualizacao do guia"

echo.
echo [1/4] Verificando alteracoes...
git add -A
git diff --cached --quiet
if not errorlevel 1 (
  echo.
  echo Nenhuma alteracao encontrada. Nada para publicar.
  goto :fim
)

echo [2/4] Commit: "%msg%"
git commit -m "%msg%"

echo.
echo [3/4] Enviando para o GitHub...
git push
if errorlevel 1 (
  echo.
  echo ERRO no git push. Verifique conexao/credenciais e tente novamente.
  goto :fim
)

echo.
echo [4/4] Publicando na Vercel (producao)...
call vercel deploy --prod --yes

echo.
echo ==========================================
echo   Concluido!
echo   Site: https://lc-tributacao.vercel.app
echo ==========================================

:fim
echo.
pause
endlocal
