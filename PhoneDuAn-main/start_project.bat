@echo off
chcp 65001 >nul
title Khởi động dự án DA1-PK36 - PK36 Store

echo.
echo ========================================
echo    🚀 KHỞI ĐỘNG DỰ ÁN DA1-PK36
echo    📱 Website bán phụ kiện điện thoại
echo ========================================
echo.

echo 📋 KIỂM TRA YÊU CẦU HỆ THỐNG:
echo.

REM Kiểm tra XAMPP
if exist "C:\xampp\xampp-control.exe" (
    echo ✅ Tìm thấy XAMPP
    set XAMPP_PATH=C:\xampp
) else if exist "C:\xampp\htdocs" (
    echo ✅ Tìm thấy XAMPP
    set XAMPP_PATH=C:\xampp
) else (
    echo ❌ Không tìm thấy XAMPP
    echo 💡 Vui lòng cài đặt XAMPP từ: https://www.apachefriends.org/
    pause
    exit /b 1
)

echo.
echo 🔧 THIẾT LẬP DỰ ÁN:
echo.

REM Copy dự án vào htdocs nếu cần
if not exist "%XAMPP_PATH%\htdocs\DA1-PK36" (
    echo 📁 Đang copy dự án vào htdocs...
    xcopy /E /I /Y "PhoneDuAn-main" "%XAMPP_PATH%\htdocs\DA1-PK36"
    if %errorlevel% equ 0 (
        echo ✅ Đã copy dự án thành công
    ) else (
        echo ❌ Lỗi khi copy dự án
        pause
        exit /b 1
    )
) else (
    echo ✅ Dự án đã có trong htdocs
)

echo.
echo 🗄️ THIẾT LẬP DATABASE:
echo.

REM Kiểm tra MySQL có chạy không
echo 🔍 Kiểm tra MySQL...
netstat -an | findstr :3306 >nul
if %errorlevel% equ 0 (
    echo ✅ MySQL đang chạy
) else (
    echo ⚠️ MySQL chưa chạy, đang khởi động...
    start "" "%XAMPP_PATH%\xampp-control.exe"
    echo 💡 Vui lòng khởi động MySQL từ XAMPP Control Panel
    echo 💡 Sau đó nhấn Enter để tiếp tục...
    pause
)

echo.
echo 📊 TẠO DATABASE:
echo.

REM Tạo database
echo 💾 Đang tạo database 'phoneweb'...
mysql -u root -e "CREATE DATABASE IF NOT EXISTS phoneweb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
if %errorlevel% equ 0 (
    echo ✅ Đã tạo database thành công
) else (
    echo ❌ Lỗi khi tạo database
    echo 💡 Hãy kiểm tra MySQL có chạy không
)

echo.
echo 📥 IMPORT DỮ LIỆU:
echo.

REM Import dữ liệu
if exist "%XAMPP_PATH%\htdocs\DA1-PK36\phoneweb.sql" (
    echo 📥 Đang import dữ liệu từ phoneweb.sql...
    mysql -u root phoneweb < "%XAMPP_PATH%\htdocs\DA1-PK36\phoneweb.sql"
    if %errorlevel% equ 0 (
        echo ✅ Đã import dữ liệu thành công
    ) else (
        echo ❌ Lỗi khi import dữ liệu
    )
) else (
    echo ❌ Không tìm thấy file phoneweb.sql
)

echo.
echo 🌐 KHỞI ĐỘNG WEBSITE:
echo.

REM Khởi động Apache nếu chưa chạy
netstat -an | findstr :80 >nul
if %errorlevel% neq 0 (
    echo ⚠️ Apache chưa chạy, đang khởi động...
    start "" "%XAMPP_PATH%\xampp-control.exe"
    echo 💡 Vui lòng khởi động Apache từ XAMPP Control Panel
)

echo.
echo 🎯 TRUY CẬP WEBSITE:
echo.
echo 🌐 Frontend: http://localhost/DA1-PK36/
echo 🔧 Admin: http://localhost/DA1-PK36/admin/
echo 📊 Kiểm tra DB: http://localhost/DA1-PK36/check_database.php
echo.

echo 🚀 Đang mở website...
start http://localhost/DA1-PK36/

echo.
echo ✅ Dự án DA1-PK36 đã được khởi động thành công!
echo 💡 Nếu gặp vấn đề, hãy kiểm tra:
echo    1. XAMPP có chạy không
echo    2. MySQL và Apache có khởi động không
echo    3. Port 80 và 3306 có bị chiếm không
echo.

pause
