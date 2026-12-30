<h2>Quản lý sản phẩm</h2>
<p>Số lượng sản phẩm: <?= count($products) ?></p>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<div class="mb-3">
    <a href="index.php?page=product&action=create" class="btn btn-primary">
        + Thêm sản phẩm
    </a>
</div>

<div class="table-responsive">
    <table class="table table-bordered table-hover align-middle bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Hình ảnh</th>
                <th>Sản phẩm</th>
                <th>Giá bán</th>
                <th>Số lượng</th>
                <th>Nổi bật</th>
                <th>Trạng thái</th>
                <th class="text-center">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <?php if (!empty($products)): ?>
                <?php foreach ($products as $product): ?>
                    <tr>
                        <td><?= htmlspecialchars((string)$product->id) ?></td>
                        <td>
                            <?php if (!empty($product->image)): ?>
                                <img src="<?= htmlspecialchars($product->image) ?>" 
                                     alt="<?= htmlspecialchars($product->name) ?>" 
                                     class="img-thumbnail" 
                                     style="width: 60px; height: 60px; object-fit: cover;">
                            <?php else: ?>
                                <span class="text-muted small">Không có ảnh</span>
                            <?php endif; ?>
                        </td>
                        <td>
                            <div class="fw-semibold"><?= htmlspecialchars($product->name) ?></div>
                            <small class="text-muted">SKU: <code><?= htmlspecialchars($product->sku) ?></code></small>
                        </td>
                        <td class="text-nowrap">
                            <?php if ($product->salePrice !== null && $product->salePrice < $product->price): ?>
                                <div class="text-danger fw-bold"><?= number_format($product->salePrice, 0, ',', '.') ?>đ</div>
                                <small class="text-muted text-decoration-line-through"><?= number_format($product->price, 0, ',', '.') ?>đ</small>
                            <?php else: ?>
                                <span class="fw-semibold"><?= number_format($product->price, 0, ',', '.') ?>đ</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center">
                            <?php if ($product->quantity > 0): ?>
                                <span class="badge bg-info text-dark"><?= htmlspecialchars((string)$product->quantity) ?></span>
                            <?php else: ?>
                                <span class="badge bg-danger">Hết hàng</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center">
                            <?php if ($product->isFeatured === 1): ?>
                                <span class="badge bg-warning text-dark">Nổi bật</span>
                            <?php else: ?>
                                <span class="text-muted small">-</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center">
                            <?php if ($product->status === 1): ?>
                                <span class="badge bg-success">Hiển thị</span>
                            <?php else: ?>
                                <span class="badge bg-secondary">Ẩn</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center text-nowrap">
                            <a href="index.php?page=product&action=edit&id=<?= $product->id ?>" 
                               class="btn btn-warning btn-sm">Sửa</a>
                            <a href="index.php?page=product&action=delete&id=<?= $product->id ?>" 
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này không?');">Xóa</a>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php else: ?>
                <tr>
                    <td colspan="9" class="text-center text-muted py-4">
                        Chưa có sản phẩm nào trong hệ thống.
                    </td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>
</div>
