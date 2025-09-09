# Hướng dẫn nhanh - PK36 Store

## 🚀 Chạy dự án trong 5 phút

### 1. Chuẩn bị
- Cài đặt XAMPP/Laragon
- Khởi động Apache và MySQL

### 2. Cấu hình database
```sql
-- Tạo database
CREATE DATABASE phoneweb;

-- Import cấu trúc
mysql -u root -p phoneweb < phoneweb.sql

-- Import dữ liệu mẫu
mysql -u root -p phoneweb < pk36_store_update.sql
```

### 3. Cấu hình môi trường
Chỉnh sửa `commons/env.php`:
```php
define('DB_HOST', 'localhost');
define('DB_NAME', 'phoneweb');
define('DB_USER', 'root');
define('DB_PASS', '');
define('BASE_URL', 'http://localhost/PhoneDuAn-main/');
define('BASE_URL_ADMIN', 'http://localhost/PhoneDuAn-main/admin/');
```

### 4. Truy cập website
- **Frontend**: http://localhost/PhoneDuAn-main/
- **Admin**: http://localhost/PhoneDuAn-main/admin/

### 5. Tài khoản mặc định
- **Admin**: admin@pk36store.com / admin123
- **Khách hàng**: customer@example.com / 123456

## 📱 Tính năng chính

### Khách hàng
- ✅ Duyệt sản phẩm theo danh mục
- ✅ Thêm vào giỏ hàng
- ✅ Đặt hàng và thanh toán
- ✅ Theo dõi đơn hàng
- ✅ Đăng ký/Đăng nhập

### Admin
- ✅ Quản lý sản phẩm
- ✅ Quản lý đơn hàng
- ✅ Quản lý khách hàng
- ✅ Thống kê bán hàng

## 🛠️ Sửa lỗi thường gặp

### Lỗi kết nối database
- Kiểm tra MySQL đã chạy chưa
- Kiểm tra thông tin kết nối trong `env.php`

### Lỗi 404
- Kiểm tra mod_rewrite đã bật chưa
- Kiểm tra đường dẫn BASE_URL

### Lỗi upload ảnh
- Kiểm tra quyền ghi thư mục `uploads/`
- Kiểm tra dung lượng upload trong php.ini

## 📞 Hỗ trợ
- Email: support@pk36store.com
- Hotline: 1900-1234

---
**PK36 Store** - Phụ kiện điện thoại chính hãng! 📱✨
