@echo off
:: Run as Administrator

set hostspath=%SystemRoot%\System32\drivers\etc\hosts

:: Backup existing hosts file
copy %hostspath% %hostspath%.bak

:: Block websites
echo 127.0.0.1 www.youtube.com >> %hostspath%
echo 127.0.0.1 youtube.com >> %hostspath%
echo 127.0.0.1 www.facebook.com >> %hostspath%
echo 127.0.0.1 facebook.com >> %hostspath%
echo 127.0.0.1 www.instagram.com >> %hostspath%
echo 127.0.0.1 instagram.com >> %hostspath%
echo 127.0.0.1 www.flipkart.com >> %hostspath%
echo 127.0.0.1 flipkart.com >> %hostspath%

:: Flush DNS
ipconfig /flushdns

echo Websites blocked successfully.
pause