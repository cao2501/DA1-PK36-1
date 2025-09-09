# 🚀 HƯỚNG DẪN CHẠY DỰ ÁN DA1-PK36

## ⚡ Cách 1: Sử dụng Script tự động (Khuyến nghị)

### Windows Batch (.bat)
```bash
# Chạy file batch với quyền Administrator
start_project.bat
```

### PowerShell (.ps1)
```powershell
# Chạy script PowerShell với quyền Administrator
.\start_project.ps1
```

## 📋 Cách 2: Thủ công

### Bước 1: Cài đặt XAMPP
1. Tải XAMPP từ: https://www.apachefriends.org/
2. Cài đặt với quyền Administrator
3. Khởi động XAMPP Control Panel

### Bước 2: Copy dự án vào htdocs
```bash
# Copy toàn bộ thư mục PhoneDuAn-main vào C:\xampp\htdocs\DA1-PK36
xcopy /E /I /Y "PhoneDuAn-main" "C:\xampp\htdocs\DA1-PK36"
```

### Bước 3: Khởi động MySQL và Apache
1. Mở XAMPP Control Panel
2. Click **Start** cho **MySQL**
3. Click **Start** cho **Apache**
4. Đảm bảo cả hai đều hiển thị **Running**

### Bước 4: Tạo database
```bash
# Mở Command Prompt với quyền Administrator
mysql -u root -e "CREATE DATABASE IF NOT EXISTS phoneweb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;"
```

### Bước 5: Import dữ liệu
```bash
# Import dữ liệu từ file SQL
mysql -u root phoneweb < "C:\xampp\htdocs\DA1-PK36\phoneweb.sql"
```

## 🎯 Truy cập website

Sau khi hoàn thành, truy cập:

- 🌐 **Frontend**: http://localhost/DA1-PK36/
- 🔧 **Admin**: http://localhost/DA1-PK36/admin/
- 📊 **Kiểm tra DB**: http://localhost/DA1-PK36/check_database.php

## 👨‍💻 Tài khoản mặc định

- **Admin**: admin / admin123
- **User**: user / user123

## 🆘 Xử lý lỗi thường gặp

### Lỗi: "Connection failed"
- ✅ Kiểm tra MySQL có chạy không
- ✅ Kiểm tra port 3306 có bị chiếm không
- ✅ Kiểm tra quyền truy cập database

### Lỗi: "Page not found"
- ✅ Kiểm tra Apache có chạy không
- ✅ Kiểm tra port 80 có bị chiếm không
- ✅ Kiểm tra dự án có trong htdocs không

### Lỗi: "Database not found"
- ✅ Kiểm tra database 'phoneweb' đã được tạo chưa
- ✅ Kiểm tra file SQL đã được import chưa

## 🔧 Yêu cầu hệ thống

- **OS**: Windows 10/11
- **XAMPP**: Phiên bản 8.0 trở lên
- **PHP**: 7.4 trở lên
- **MySQL**: 5.7 trở lên
- **RAM**: Tối thiểu 4GB
- **Quyền**: Administrator

## 📱 Tính năng dự án

- 🛍️ **Quản lý sản phẩm**: Thêm, sửa, xóa phụ kiện điện thoại
- 📂 **Quản lý danh mục**: Phân loại theo loại phụ kiện
- 🛒 **Giỏ hàng**: Thêm, cập nhật, xóa sản phẩm
- 📋 **Đơn hàng**: Theo dõi và xử lý đơn hàng
- 👥 **Tài khoản**: Đăng ký, đăng nhập, phân quyền
- 🎨 **Giao diện**: Responsive design, AdminLTE theme

## 🚀 Khởi động nhanh

1. **Chạy script**: `start_project.bat` hoặc `start_project.ps1`
2. **Đợi hoàn thành**: Script sẽ tự động thiết lập mọi thứ
3. **Truy cập website**: http://localhost/DA1-PK36/
4. **Đăng nhập admin**: admin / admin123

---

**🎉 Chúc bạn thành công với dự án DA1-PK36! 🚀**
