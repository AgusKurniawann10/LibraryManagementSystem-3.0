<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>

<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container-fluid">
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <a class="navbar-brand" href="${pageContext.request.contextPath}/dashboard">
            <i class="fas fa-book-open"></i> Perpustakaan Digital
        </a>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-book"></i> Buku
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/books/data">Data Buku</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/books/tambah">Tambah Buku</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/books/copies">Manajemen Copy</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/books/search">Pencarian Buku</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-users"></i> Siswa
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/students/data">Data Siswa</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/students/tambah">Tambah Siswa</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/students/import">Import Excel</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/students/search">Pencarian Siswa</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-exchange-alt"></i> Transaksi
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/borrowings/peminjaman">Peminjaman</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/borrowings/pengembalian">Pengembalian</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/borrowings/realtime">Real-time Monitor</a></li>
                    </ul>
                </li>
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">
                        <i class="fas fa-chart-bar"></i> Laporan
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/history/riwayat">Riwayat Peminjaman</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/history/search">Pencarian Riwayat</a></li>
                        <li><a class="dropdown-item" href="${pageContext.request.contextPath}/history/delete-multiple">Hapus Riwayat</a></li>
                    </ul>
                </li>
            </ul>
            
            <div class="d-flex align-items-center">
                <div class="me-3 text-white">
                    <i class="fas fa-clock"></i> <span id="navbarClock"></span>
                </div>
                <div class="dropdown">
                    <button class="btn btn-light dropdown-toggle" type="button" data-bs-toggle="dropdown">
                        <i class="fas fa-user-circle"></i> ${sessionScope.user.namaLengkap}
                    </button>
                    <ul class="dropdown-menu dropdown-menu-end">
                        <li><a class="dropdown-item" href="#"><i class="fas fa-user"></i> Profile</a></li>
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item text-danger" href="${pageContext.request.contextPath}/logout" onclick="return confirm('Yakin ingin logout?')">
                            <i class="fas fa-sign-out-alt"></i> Logout
                        </a></li>
                    </ul>
                </div>
            </div>
        </div>
    </div>
</nav>

<style>
.navbar { box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
.dropdown-menu { border-radius: 8px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
.dropdown-item:hover { background: #f0f0f0; }
#navbarClock { font-family: monospace; font-size: 0.9rem; }
</style>

<script>
function updateNavbarClock() {
    const clockSpan = document.getElementById('navbarClock');
    if (clockSpan) {
        const now = new Date();
        clockSpan.textContent = now.toLocaleTimeString('id-ID');
    }
}
updateNavbarClock();
setInterval(updateNavbarClock, 1000);
</script>