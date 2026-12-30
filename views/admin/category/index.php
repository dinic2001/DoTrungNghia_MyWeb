<div class="d-flex justify-content-between align-items-center mb-4">
    <div>
        <h2 class="fw-bold mb-1">Quản lý danh mục</h2>
        <p class="text-muted mb-0"><?= count($categories) ?> danh mục trong hệ thống</p>
    </div>
    <a href="index.php?page=category&action=create" class="btn btn-primary px-3 py-2 fw-medium">
        + Thêm danh mục
    </a>
</div>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<?php if (($_GET["mess"] ?? "") === "deleted"): ?>
    <div class="alert alert-success">
        Xóa danh mục thành công.
    </div>
<?php elseif (($_GET["mess"] ?? "") === "delete_failed"): ?>
    <div class="alert alert-danger">
        Không thể xóa danh mục.
    </div>
<?php endif; ?>

<div class="card border-0 shadow-sm rounded-3 overflow-hidden">
    <div class="table-responsive">
        <table class="table table-hover align-middle mb-0 bg-white">
            <thead class="table-light text-secondary">
                <tr>
                    <th class="ps-4 py-3 fw-semibold">ID</th>
                    <th class="py-3 fw-semibold">Tên danh mục</th>
                    <th class="py-3 fw-semibold">Slug</th>
                    <th class="py-3 fw-semibold">Mô tả</th>
                    <th class="py-3 fw-semibold">Trạng thái</th>
                    <th class="pe-4 py-3 fw-semibold">Thao tác</th>
                </tr>
            </thead>
            <tbody>
                <?php if (!empty($categories)): ?>
                    <?php foreach ($categories as $category): ?>
                        <tr>
                            <td class="ps-4 py-3 text-muted"><?= htmlspecialchars((string)$category->id) ?></td>
                            <td class="py-3 fw-bold text-dark"><?= htmlspecialchars($category->name) ?></td>
                            <td class="py-3 text-secondary"><?= htmlspecialchars($category->slug ?? '') ?></td>
                            <td class="py-3 text-secondary"><?= htmlspecialchars($category->description ?? '') ?></td>
                            <td class="py-3">
                                <?php if ($category->status == 1): ?>
                                    <span class="badge rounded-pill bg-success px-3 py-2 fw-medium">Hoạt động</span>
                                <?php else: ?>
                                    <span class="badge rounded-pill bg-secondary px-3 py-2 fw-medium">Ngừng hoạt động</span>
                                <?php endif; ?>
                            </td>
                            <td class="pe-4 py-3 text-nowrap">
                                <a href="index.php?page=category&action=edit&id=<?= $category->id ?>"
                                    class="btn btn-outline-primary btn-sm rounded-3 px-3 me-1">
                                    Sửa
                                </a>
                                <form method="POST"
                                    action="index.php?page=category&action=delete"
                                    class="d-inline"
                                    onsubmit="return confirm('Bạn có muốn xóa danh mục này?')">
                                    <input type="hidden" name="id" value="<?= $category->id ?>">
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
                            Chưa có danh mục nào trong hệ thống.
                        </td>
                    </tr>
                <?php endif; ?>
            </tbody>
        </table>
    </div>
</div>