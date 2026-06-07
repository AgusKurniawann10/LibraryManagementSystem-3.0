<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="sidebar">
    <div class="sidebar-header">
        <h4>📚 Perpustakaan Digital</h4>
        <p>SMK Islam Insan Mulia</p>
    </div>
    <div class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/dashboard" class="menu-item">
            <i class="fas fa-tachometer-alt"></i> Dashboard
        </a>
        <div class="menu-divider">Manajemen Buku</div>
        <a href="${pageContext.request.contextPath}/books/data" class="menu-item">
            <i class="fas fa-book"></i> Data Buku
        </a>
        <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item">
            <i class="fas fa-plus-circle"></i> Tambah Buku
        </a>
        <a href="${pageContext.request.contextPath}/books/copies" class="menu-item">
            <i class="fas fa-copy"></i> Manajemen Copy
        </a>
        
        <div class="menu-divider">Manajemen Siswa</div>
        <a href="${pageContext.request.contextPath}/students/data" class="menu-item">
            <i class="fas fa-users"></i> Data Siswa
        </a>
        <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item">
            <i class="fas fa-user-plus"></i> Tambah Siswa
        </a>
        <a href="${pageContext.request.contextPath}/students/import" class="menu-item">
            <i class="fas fa-file-excel"></i> Import Excel
        </a>
        
        <div class="menu-divider">Transaksi</div>
        <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item">
            <i class="fas fa-hand-holding-heart"></i> Peminjaman
        </a>
        <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item">
            <i class="fas fa-undo-alt"></i> Pengembalian
        </a>
        <a href="${pageContext.request.contextPath}/borrowings/realtime" class="menu-item">
            <i class="fas fa-chart-line"></i> Real-time Monitor
        </a>
        
        <div class="menu-divider">Laporan</div>
        <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item">
            <i class="fas fa-history"></i> Riwayat
        </a>
        <a href="${pageContext.request.contextPath}/history/delete-multiple" class="menu-item">
            <i class="fas fa-trash-alt"></i> Hapus Riwayat
        </a>
    </div>
</div>

<style>
.sidebar {
    position: fixed;
    left: 0;
    top: 0;
    height: 100%;
    width: 260px;
    background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%);
    color: white;
    overflow-y: auto;
    z-index: 1000;
}
.sidebar-header {
    padding: 20px;
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.1);
}
.sidebar-header h4 { margin: 0; font-size: 1.2rem; }
.sidebar-header p { font-size: 0.8rem; opacity: 0.8; margin: 5px 0 0; }
.sidebar-menu { padding: 20px 0; }
.menu-divider {
    padding: 10px 25px;
    font-size: 0.7rem;
    text-transform: uppercase;
    letter-spacing: 1px;
    color: rgba(255,255,255,0.5);
    border-top: 1px solid rgba(255,255,255,0.1);
    margin-top: 10px;
}
.menu-divider:first-of-type { border-top: none; margin-top: 0; }
.menu-item {
    padding: 12px 25px;
    display: flex;
    align-items: center;
    gap: 12px;
    color: white;
    text-decoration: none;
    transition: all 0.3s;
}
.menu-item:hover {
    background: rgba(255,255,255,0.1);
    padding-left: 30px;
    color: white;
}
.menu-item i { width: 25px; font-size: 1.1rem; }
.main-content { margin-left: 260px; min-height: 100vh; }
@media (max-width: 768px) {
    .sidebar { left: -260px; transition: left 0.3s; }
    .sidebar.show { left: 0; }
    .main-content { margin-left: 0; }
    .menu-toggle {
        display: block;
        position: fixed;
        top: 15px;
        left: 15px;
        z-index: 1001;
        background: #1a252f;
        color: white;
        border: none;
        border-radius: 5px;
        padding: 10px;
        cursor: pointer;
    }
}
</style>