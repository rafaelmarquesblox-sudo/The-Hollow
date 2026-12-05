@echo off
title Compilar The Hollow: The Last Days (v14.0 Deluxe)
echo ======================================================
echo  Compilando TheHollow-14.0-LAST-DAYS-DELUXE.jar ...
echo ======================================================
where mvn >nul 2>nul
if %errorlevel% neq 0 (
    echo [AVISO] Maven (mvn) nao encontrado no seu Windows!
    echo Suba esta pasta no GitHub e baixe o .jar pronto na aba Actions ^> Artifacts.
    pause
    exit /b 1
)
call mvn clean package -DskipTests
echo.
echo Se nao houve erros, o arquivo .jar esta na pasta: target\
pause
