@echo off
set hostspath=%SystemRoot%\System32\drivers\etc\hosts

copy %hostspath%.bak %hostspath%

ipconfig /flushdns

echo Websites unblocked successfully.
pause