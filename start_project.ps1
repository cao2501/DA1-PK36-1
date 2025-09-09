# Script PowerShell để khởi động dự án DA1-PK36 - PK36 Store
# Chạy script này với quyền Administrator

Write-Host "🚀 KHỞI ĐỘNG DỰ ÁN DA1-PK36 - PK36 Store" -ForegroundColor Green
Write-Host "===============================================" -ForegroundColor Green
Write-Host "📱 Website bán phụ kiện điện thoại" -ForegroundColor Cyan
Write-Host ""

Write-Host "📋 KIỂM TRA YÊU CẦU HỆ THỐNG:" -ForegroundColor Yellow
Write-Host ""

# Kiểm tra XAMPP
$xamppPath = $null
if (Test-Path "C:\xampp\xampp-control.exe") {
    $xamppPath = "C:\xampp"
    Write-Host "✅ Tìm thấy XAMPP tại: $xamppPath" -ForegroundColor Green
} elseif (Test-Path "C:\xampp\htdocs") {
    $xamppPath = "C:\xampp"
    Write-Host "✅ Tìm thấy XAMPP tại: $xamppPath" -ForegroundColor Green
} else {
    Write-Host "❌ Không tìm thấy XAMPP" -ForegroundColor Red
    Write-Host "💡 Vui lòng cài đặt XAMPP từ: https://www.apachefriends.org/" -ForegroundColor Yellow
    Read-Host "Nhấn Enter để thoát"
    exit 1
}

Write-Host ""
Write-Host "🔧 THIẾT LẬP DỰ ÁN:" -ForegroundColor Yellow
Write-Host ""

# Copy dự án vào htdocs nếu cần
$htdocsPath = "$xamppPath\htdocs\DA1-PK36"
if (-not (Test-Path $htdocsPath)) {
    Write-Host "📁 Đang copy dự án vào htdocs..." -ForegroundColor Cyan
    try {
        Copy-Item -Path "PhoneDuAn-main" -Destination $htdocsPath -Recurse -Force
        Write-Host "✅ Đã copy dự án thành công" -ForegroundColor Green
    } catch {
        Write-Host "❌ Lỗi khi copy dự án: $($_.Exception.Message)" -ForegroundColor Red
        Read-Host "Nhấn Enter để thoát"
        exit 1
    }
} else {
    Write-Host "✅ Dự án đã có trong htdocs" -ForegroundColor Green
}

Write-Host ""
Write-Host "🗄️ THIẾT LẬP DATABASE:" -ForegroundColor Yellow
Write-Host ""

# Kiểm tra MySQL có chạy không
Write-Host "🔍 Kiểm tra MySQL..." -ForegroundColor Cyan
$mysqlRunning = Get-NetTCPConnection -LocalPort 3306 -ErrorAction SilentlyContinue
if ($mysqlRunning) {
    Write-Host "✅ MySQL đang chạy" -ForegroundColor Green
} else {
    Write-Host "⚠️ MySQL chưa chạy, đang khởi động XAMPP Control Panel..." -ForegroundColor Yellow
    Start-Process "$xamppPath\xampp-control.exe"
    Write-Host "💡 Vui lòng khởi động MySQL từ XAMPP Control Panel" -ForegroundColor Yellow
    Write-Host "💡 Sau đó nhấn Enter để tiếp tục..." -ForegroundColor Cyan
    Read-Host
}

Write-Host ""
Write-Host "📊 TẠO DATABASE:" -ForegroundColor Yellow
Write-Host ""

# Tạo database
Write-Host "💾 Đang tạo database 'phoneweb'..." -ForegroundColor Cyan
try {
    $mysqlCmd = "mysql -u root -e `"CREATE DATABASE IF NOT EXISTS phoneweb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;`""
    Invoke-Expression $mysqlCmd
    Write-Host "✅ Đã tạo database thành công" -ForegroundColor Green
} catch {
    Write-Host "❌ Lỗi khi tạo database: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "💡 Hãy kiểm tra MySQL có chạy không" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "📥 IMPORT DỮ LIỆU:" -ForegroundColor Yellow
Write-Host ""

# Import dữ liệu
$sqlFile = "$htdocsPath\phoneweb.sql"
if (Test-Path $sqlFile) {
    Write-Host "📥 Đang import dữ liệu từ phoneweb.sql..." -ForegroundColor Cyan
    try {
        $importCmd = "mysql -u root phoneweb < `"$sqlFile`""
        Invoke-Expression $importCmd
        Write-Host "✅ Đã import dữ liệu thành công" -ForegroundColor Green
    } catch {
        Write-Host "❌ Lỗi khi import dữ liệu: $($_.Exception.Message)" -ForegroundColor Red
    }
} else {
    Write-Host "❌ Không tìm thấy file phoneweb.sql" -ForegroundColor Red
}

Write-Host ""
Write-Host "🌐 KHỞI ĐỘNG WEBSITE:" -ForegroundColor Yellow
Write-Host ""

# Kiểm tra Apache có chạy không
$apacheRunning = Get-NetTCPConnection -LocalPort 80 -ErrorAction SilentlyContinue
if (-not $apacheRunning) {
    Write-Host "⚠️ Apache chưa chạy, đang khởi động XAMPP Control Panel..." -ForegroundColor Yellow
    Start-Process "$xamppPath\xampp-control.exe"
    Write-Host "💡 Vui lòng khởi động Apache từ XAMPP Control Panel" -ForegroundColor Yellow
}

Write-Host ""
Write-Host "🎯 TRUY CẬP WEBSITE:" -ForegroundColor Yellow
Write-Host ""
Write-Host "🌐 Frontend: http://localhost/DA1-PK36/" -ForegroundColor Cyan
Write-Host "🔧 Admin: http://localhost/DA1-PK36/admin/" -ForegroundColor Cyan
Write-Host "📊 Kiểm tra DB: http://localhost/DA1-PK36/check_database.php" -ForegroundColor Cyan
Write-Host ""

Write-Host "🚀 Đang mở website..." -ForegroundColor Green
Start-Process "http://localhost/DA1-PK36/"

Write-Host ""
Write-Host "✅ Dự án DA1-PK36 đã được khởi động thành công!" -ForegroundColor Green
Write-Host "💡 Nếu gặp vấn đề, hãy kiểm tra:" -ForegroundColor Yellow
Write-Host "   1. XAMPP có chạy không" -ForegroundColor White
Write-Host "   2. MySQL và Apache có khởi động không" -ForegroundColor White
Write-Host "   3. Port 80 và 3306 có bị chiếm không" -ForegroundColor White
Write-Host ""

Read-Host "Nhấn Enter để thoát"
