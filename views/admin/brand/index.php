<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h2 class="fw-bold mb-1">Quản lý thương hiệu</h2>
        <p class="text-muted mb-0"><?= count($brands) ?> thương hiệu trong hệ thống</p>
    </div>
    <a href="index.php?page=brand&action=create" class="btn btn-primary px-3 py-2 fw-medium">
        + Thêm thương hiệu
    </a>
</div>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<?php if (($_GET["mess"] ?? "") === "deleted"): ?>
    <div class="alert alert-success">
        Xóa thương hiệu thành công.
    </div>
<?php elseif (($_GET["mess"] ?? "") === "delete_failed"): ?>
    <div class="alert alert-danger">
        Không thể xóa thương hiệu.
    </div>
<?php endif; ?>

<div class="card border-0 shadow-sm rounded-3 overflow-hidden">
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 bg-white">
            <thead class="table-light text-secondary">
                <tr>
                    <th class="ps-4 py-3 fw-semibold">ID</th>
                    <th class="py-3 fw-semibold">Tên thương hiệu</th>
                    <th class="py-3 fw-semibold">Slug</th>
                    <th class="py-3 fw-semibold">Mô tả</th>
                    <th class="py-3 fw-semibold">Trạng thái</th>
                    <th class="pe-4 py-3 fw-semibold">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <?php if (!empty($brands)): ?>
                    <?php foreach ($brands as $brand): ?>
                        <tr>
                            <td class="ps-4 py-3 text-muted"><?= htmlspecialchars((string)$brand->id) ?></td>
                            <td class="py-3 fw-bold text-dark"><?= htmlspecialchars($brand->name) ?></td>
                            <td class="py-3 text-secondary"><?= htmlspecialchars($brand->slug ?? '') ?></td>
                            <td class="py-3 text-secondary"><?= htmlspecialchars($brand->description ?? '') ?></td>
                            <td class="py-3">
                                <?php if ($brand->status == 1): ?>
                                    <span class="badge rounded-pill bg-success px-3 py-2 fw-medium">Hoạt động</span>
                                <?php else: ?>
                                    <span class="badge rounded-pill bg-secondary px-3 py-2 fw-medium">Ngừng hoạt động</span>
                                <?php endif; ?>
                            </td>
                            <td class="pe-4 py-3 text-nowrap">
                                <a href="index.php?page=brand&action=edit&id=<?= $brand->id ?>"
                                   class="btn btn-outline-primary btn-sm rounded-3 px-3 me-1">
                                    Sửa
                                </a>
                                <form method="POST"
                                      action="index.php?page=brand&action=delete"
                                      class="d-inline"
                                      onsubmit="return confirm('Bạn có muốn xóa thương hiệu này?')">
                                    <input type="hidden" name="id" value="<?= $brand->id ?>">
                                    <button type="submit" class="btn btn-outline-danger btn-sm rounded-3 px-3">
                                        Xóa
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <?php endforeach; ?>
                <?php else: ?>
                    <tr>
                        <td colspan="6" class="text-center text-muted py-4">
                            Chưa có thương hiệu nào trong hệ thống.
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</div>
