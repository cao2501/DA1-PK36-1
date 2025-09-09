# PK36 Store - Website Bán Phụ Kiện Điện Thoại

## Giới thiệu
PK36 Store là website bán phụ kiện điện thoại chính hãng với đầy đủ tính năng thương mại điện tử. Website được xây dựng bằng PHP thuần với kiến trúc MVC.

## Tính năng chính

### Frontend (Khách hàng)
- **Trang chủ**: Hiển thị sản phẩm mới và thông tin cửa hàng
- **Danh mục sản phẩm**: 6 danh mục chính:
  - Ốp lưng điện thoại
  - Tai nghe & Loa
  - Sạc dự phòng & Cáp sạc
  - Màn hình & Bảo vệ
  - Gimbal & Camera
  - Phụ kiện khác
- **Danh sách sản phẩm**: Hiển thị tất cả sản phẩm với phân trang
- **Chi tiết sản phẩm**: Thông tin chi tiết, hình ảnh, giá cả
- **Giỏ hàng**: Thêm, sửa, xóa sản phẩm
- **Thanh toán**: Đặt hàng và thanh toán
- **Quản lý đơn hàng**: Xem lịch sử đơn hàng
- **Đăng ký/Đăng nhập**: Tài khoản khách hàng

### Backend (Admin)
- **Dashboard**: Thống kê tổng quan
- **Quản lý danh mục**: Thêm, sửa, xóa danh mục
- **Quản lý sản phẩm**: CRUD sản phẩm với hình ảnh
- **Quản lý tài khoản**: Quản lý người dùng và khách hàng
- **Quản lý đơn hàng**: Xem và cập nhật trạng thái đơn hàng

## Cài đặt và chạy dự án

### Yêu cầu hệ thống
- PHP 8.0 trở lên
- MySQL/MariaDB
- Web server (Apache/Nginx)
- Composer (khuyến nghị)

### Bước 1: Clone dự án
```bash
git clone [repository-url]
cd PhoneDuAn-main
```

### Bước 2: Cấu hình database
1. Tạo database mới trong MySQL
2. Import file `phoneweb.sql` để tạo cấu trúc database
3. Import file `pk36_store_update.sql` để cập nhật dữ liệu mẫu

### Bước 3: Cấu hình môi trường
Chỉnh sửa file `commons/env.php`:
```php
<?php
// Database
define('DB_HOST', 'localhost');
define('DB_NAME', 'phoneweb');
define('DB_USER', 'root');
define('DB_PASS', '');

// URL
define('BASE_URL', 'http://localhost/PhoneDuAn-main/');
define('BASE_URL_ADMIN', 'http://localhost/PhoneDuAn-main/admin/');
```

### Bước 4: Chạy dự án
1. Khởi động web server (XAMPP, Laragon, etc.)
2. Truy cập: `http://localhost/PhoneDuAn-main/`

## Cấu trúc thư mục
```
PhoneDuAn-main/
├── admin/                 # Backend admin
│   ├── controllers/       # Admin controllers
│   ├── models/           # Admin models
│   ├── views/            # Admin views
│   └── assets/           # Admin assets
├── commons/              # Common files
│   ├── env.php          # Environment config
│   └── function.php     # Helper functions
├── controllers/          # Frontend controllers
├── models/              # Frontend models
├── views/               # Frontend views
├── uploads/             # Uploaded images
└── index.php            # Main entry point
```

## Tài khoản mặc định

### Admin
- Email: admin@pk36store.com
- Password: admin123

### Khách hàng mẫu
- Email: customer@example.com
- Password: 123456

## Danh mục sản phẩm mẫu

### 1. Ốp lưng điện thoại
- Ốp lưng iPhone 15 Pro Max trong suốt
- Ốp lưng Samsung Galaxy S24 Ultra
- Ốp lưng Xiaomi 14 Pro silicon

### 2. Tai nghe & Loa
- Tai nghe AirPods Pro 2 chính hãng
- Tai nghe Samsung Galaxy Buds2 Pro
- Loa bluetooth JBL Flip 6

### 3. Sạc dự phòng & Cáp sạc
- Sạc dự phòng Anker 20000mAh
- Cáp sạc nhanh USB-C 100W
- Sạc không dây 15W MagSafe

### 4. Màn hình & Bảo vệ
- Kính cường lực iPhone 15 Pro Max
- Màn hình bảo vệ Samsung S24 Ultra
- Đế sạc đứng 3 trong 1

### 5. Gimbal & Camera
- Gimbal DJI OM 6 chống rung
- Ống kính macro cho điện thoại
- Đèn LED vòng chụp ảnh

### 6. Phụ kiện khác
- Bao da da thật iPhone 15 Pro
- Giá đỡ điện thoại đa năng
- Bàn phím bluetooth không dây

## Tính năng nổi bật

### Bảo mật
- Mã hóa mật khẩu
- Validation dữ liệu đầu vào
- Bảo vệ SQL injection
- Session management

### Giao diện
- Responsive design
- Bootstrap 5
- Modern UI/UX
- Tương thích mobile

### Hiệu suất
- Tối ưu hóa database
- Caching session
- Compressed assets
- Lazy loading images

## Hướng dẫn sử dụng

### Cho khách hàng
1. **Đăng ký tài khoản**: Truy cập "Đăng ký" để tạo tài khoản mới
2. **Duyệt sản phẩm**: Xem danh mục và sản phẩm
3. **Thêm vào giỏ**: Click "Thêm vào giỏ" trên sản phẩm
4. **Thanh toán**: Vào giỏ hàng và tiến hành đặt hàng
5. **Theo dõi đơn hàng**: Xem trạng thái đơn hàng trong "Đơn hàng của tôi"

### Cho admin
1. **Đăng nhập admin**: Sử dụng tài khoản admin
2. **Quản lý sản phẩm**: Thêm, sửa, xóa sản phẩm
3. **Quản lý đơn hàng**: Cập nhật trạng thái đơn hàng
4. **Quản lý khách hàng**: Xem danh sách khách hàng
5. **Thống kê**: Xem báo cáo tổng quan

## Đóng góp
Dự án này được phát triển cho mục đích học tập và thương mại. Mọi đóng góp đều được chào đón.

## License
MIT License - Xem file LICENSE để biết thêm chi tiết.

## Liên hệ
- Email: support@pk36store.com
- Website: https://pk36store.com
- Hotline: 1900-1234

---
**PK36 Store** - Phụ kiện điện thoại chính hãng, chất lượng cao, giá tốt nhất!
