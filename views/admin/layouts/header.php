<header class="navbar navbar-dark bg-dark sticky-top px-3 shadow-sm" style="height: 56px; z-index: 1030;">
    <a class="navbar-brand fw-bold mb-0" href="index.php?page=dashboard">MyShop Admin</a>

    <div class="dropdown">
        <a href="#" class="text-white text-decoration-none dropdown-toggle small fw-semibold" 
           id="adminDropdown" data-bs-toggle="dropdown" aria-expanded="false">
            <?= htmlspecialchars($_SESSION['user']['fullname'] ?? 'Admin') ?>
        </a>
        <ul class="dropdown-menu dropdown-menu-end shadow" aria-labelledby="adminDropdown">
            <li><a class="dropdown-item" href="index.php?page=profile">Thông tin tài khoản</a></li>
            <li><hr class="dropdown-divider"></li>
            <li><a class="dropdown-item text-danger" href="index.php?page=logout">Đăng xuất</a></li>
        </ul>
    </div>
</header>