@echo off
setlocal

cd /d "%~dp0"

if not exist ".env" (
  echo Enter your Gemini API key to create .env.
  powershell -NoProfile -Command "$ErrorActionPreference = 'Stop'; $secure = Read-Host -Prompt 'Gemini API key' -AsSecureString; if ($secure.Length -eq 0) { exit 1 }; $ptr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure); try { $key = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($ptr); $key = $key.Replace('\', '\\').Replace([string][char]39, '\' + [char]39); [IO.File]::WriteAllText('.env', 'GEMINI_API_KEY=' + [char]39 + $key + [char]39 + [Environment]::NewLine, [Text.UTF8Encoding]::new($false)) } finally { [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($ptr) }"
  if errorlevel 1 (
    echo Failed to create .env. A Gemini API key is required.
    exit /b 1
  )
)

docker compose --env-file .env up --build -d
exit /b %errorlevel%
