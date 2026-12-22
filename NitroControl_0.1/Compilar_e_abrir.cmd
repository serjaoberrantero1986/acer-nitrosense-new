@echo off
setlocal
cd /d "%~dp0"
set "FX=%WINDIR%\Microsoft.NET\Framework64\v4.0.30319"
if not exist "%FX%\csc.exe" (
  echo Compilador .NET Framework nao encontrado. Consulte LEIA-ME.txt.
  pause
  exit /b 1
)
set "XAML=%FX%\System.Xaml.dll"
if not exist "%XAML%" set "XAML=%FX%\WPF\System.Xaml.dll"
"%FX%\csc.exe" /nologo /target:winexe /platform:x64 /optimize+ /codepage:65001 /out:NitroControl.exe /r:"%FX%\WPF\PresentationCore.dll" /r:"%FX%\WPF\PresentationFramework.dll" /r:"%FX%\WPF\WindowsBase.dll" /r:"%XAML%" /r:"%FX%\System.Management.dll" /r:"%FX%\System.Web.Extensions.dll" NitroControl.cs
if errorlevel 1 (
  echo Falha ao compilar. Copie ou fotografe o erro para diagnostico.
  pause
  exit /b 1
)
echo Compilado. Abrindo a demonstracao.
start "" "%~dp0NitroControl.exe"
