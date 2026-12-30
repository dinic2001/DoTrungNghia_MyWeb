<div class="d-flex justify-content-between align-items-center mb-4">
    <h2 class="fw-bold mb-0">Cập nhật danh mục</h2>
    <a href="index.php?page=category" class="btn btn-outline-secondary btn-sm px-3 py-2 bg-white">
        &larr; Quay lại
    </a>
</div>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<div class="card border-0 shadow-sm rounded-3">
    <div class="card-body p-4">
        <form method="POST" action="index.php?page=category&action=update">
            <input type="hidden" name="id" value="<?= htmlspecialchars((string)$category->id) ?>">

            <div class="mb-3">
                <label class="form-label fw-medium">Tên danh mục <span class="text-danger">*</span></label>
                <input type="text" name="name" class="form-control" 
                       value="<?= htmlspecialchars($category->name ?? '') ?>" required>
            </div>

            <div class="mb-3">
                <label class="form-label fw-medium">Slug</label>
                <input type="text" name="slug" class="form-control" 
                       value="<?= htmlspecialchars($category->slug ?? '') ?>">
                <div class="form-text text-muted">Có thể để trống.</div>
            </div>

            <div class="mb-3">
                <label class="form-label fw-medium">Mô tả</label>
                <textarea name="description" class="form-control" rows="4"><?= htmlspecialchars($category->description ?? '') ?></textarea>
            </div>

            <div class="mb-4">
                <label class="form-label fw-medium">Trạng thái</label>
                <select name="status" class="form-select">
                    <option value="1" <?= ($category->status ?? 1) == 1 ? 'selected' : '' ?>>Hoạt động</option>
                    <option value="0" <?= ($category->status ?? 1) == 0 ? 'selected' : '' ?>>Ngừng hoạt động</option>
                </select>
            </div>

            <div class="d-flex gap-2">
                <button type="submit" class="btn btn-primary px-3">
                    Lưu dữ liệu
                </button>
                <a href="index.php?page=category" class="btn btn-outline-secondary px-3">
                    Hủy
                </a>
            </div>
        </form>
    </div>
</div>
