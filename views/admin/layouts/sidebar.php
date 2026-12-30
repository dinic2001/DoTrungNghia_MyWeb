<?php $currentPage = $_GET['page'] ?? 'dashboard'; ?>

<div class="sticky-top overflow-auto p-3" 
     style="top: 56px; height: calc(100vh - 56px); z-index: 1000; background-color: #f1f3f5;">

    <div class="nav nav-pills flex-column gap-1">
        <a href="index.php?page=dashboard"
           class="nav-link <?= $currentPage === 'dashboard' ? 'active' : 'text-dark' ?>">
            Tổng quan
        </a>
        <a href="index.php?page=category"
           class="nav-link <?= $currentPage === 'category' ? 'active' : 'text-dark' ?>">
            Quản lý danh mục
        </a>
        <a href="index.php?page=brand"
           class="nav-link <?= $currentPage === 'brand' ? 'active' : 'text-dark' ?>">
            Quản lý thương hiệu
        </a>
        <a href="index.php?page=product"
           class="nav-link <?= $currentPage === 'product' ? 'active' : 'text-dark' ?>">
            Quản lý sản phẩm
        </a>
        <a href="index.php?page=user"
           class="nav-link <?= $currentPage === 'user' ? 'active' : 'text-dark' ?>">
            Quản lý người dùng
        </a>
    </div>
</div>
