<h2>Quản lý người dùng</h2>
<p>Số lượng người dùng: <?= count($users) ?></p>

<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>

<div class="mb-3">
    <a href="index.php?page=user&action=create" class="btn btn-primary">
        + Thêm người dùng
    </a>
</div>

<div class="table-responsive">
    <table class="table table-bordered table-hover align-middle bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Avatar</th>
                <th>Họ tên / Tài khoản</th>
                <th>Liên hệ</th>
                <th>Địa chỉ</th>
                <th>Vai trò</th>
                <th>Trạng thái</th>
                <th class="text-center">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <?php if (!empty($users)): ?>
                <?php foreach ($users as $user): ?>
                    <tr>
                        <td><?= htmlspecialchars((string)$user->id) ?></td>
                        <td>
                            <?php if (!empty($user->avatar)): ?>
                                <img src="<?= htmlspecialchars($user->avatar) ?>" 
                                     alt="<?= htmlspecialchars($user->fullname) ?>" 
                                     class="rounded-circle border" 
                                     style="width: 50px; height: 50px; object-fit: cover;">
                            <?php else: ?>
                                <span class="text-muted small">Không có ảnh</span>
                            <?php endif; ?>
                        </td>
                        <td>
                            <div class="fw-semibold"><?= htmlspecialchars($user->fullname) ?></div>
                            <small class="text-muted">@<?= htmlspecialchars($user->username) ?></small>
                        </td>
                        <td class="small">
                            <div><?= htmlspecialchars($user->email) ?></div>
                            <?php if (!empty($user->phone)): ?>
                                <div class="text-muted"><?= htmlspecialchars($user->phone) ?></div>
                            <?php endif; ?>
                        </td>
                        <td class="small"><?= htmlspecialchars($user->address ?? '') ?></td>
                        <td class="text-center">
                            <?php if ($user->role === 'admin'): ?>
                                <span class="badge bg-primary">Quản trị viên</span>
                            <?php elseif ($user->role === 'staff'): ?>
                                <span class="badge bg-secondary">Nhân viên</span>
                            <?php else: ?>
                                <span class="badge bg-light text-dark border">Khách hàng</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center">
                            <?php if ($user->status === 1): ?>
                                <span class="badge bg-success">Hoạt động</span>
                            <?php else: ?>
                                <span class="badge bg-secondary">Khóa</span>
                            <?php endif; ?>
                        </td>
                        <td class="text-center text-nowrap">
                            <a href="index.php?page=user&action=edit&id=<?= $user->id ?>" 
                               class="btn btn-warning btn-sm">Sửa</a>
                            <a href="index.php?page=user&action=delete&id=<?= $user->id ?>" 
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Bạn có chắc chắn muốn xóa người dùng này không?');">Xóa</a>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php else: ?>
                <tr>
                    <td colspan="9" class="text-center text-muted py-4">
                        Chưa có người dùng nào trong hệ thống.
                    </td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>
</div>
