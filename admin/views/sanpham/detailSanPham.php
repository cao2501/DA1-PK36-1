<h2>Chi tiết sản phẩm</h2>
<?php if (!empty($sanPham)): ?>
    <p><b>Tên:</b> <?= $sanPham['ten_san_pham'] ?></p>
    <p><b>Giá:</b> <?= $sanPham['gia'] ?> VNĐ</p>
    <p><b>Mô tả:</b> <?= $sanPham['mo_ta'] ?></p>
<?php else: ?>
    <p>Không tìm thấy sản phẩm</p>
<?php endif; ?>
