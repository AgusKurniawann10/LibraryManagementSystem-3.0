<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manajemen Copy Buku - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; }
        .sidebar-header { padding: 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h4 { margin: 0; font-size: 1.2rem; }
        .sidebar-header p { font-size: 0.8rem; opacity: 0.8; margin: 5px 0 0; }
        .sidebar-menu { padding: 20px 0; }
        .sidebar-menu .menu-item { padding: 12px 25px; display: flex; align-items: center; gap: 12px; color: white; text-decoration: none; transition: all 0.3s; }
        .sidebar-menu .menu-item:hover { background: rgba(255,255,255,0.1); padding-left: 30px; }
        .sidebar-menu .menu-item i { width: 25px; font-size: 1.1rem; }
        .main-content { margin-left: 260px; padding: 20px; }
        .top-navbar { background: white; padding: 15px 25px; border-radius: 10px; margin-bottom: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); display: flex; justify-content: space-between; align-items: center; }
        .page-title { font-size: 1.5rem; font-weight: bold; color: #333; }
        .btn-back { background: #6c757d; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; }
        .btn-back:hover { background: #5a6268; transform: translateY(-2px); }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .copy-badge { display: inline-block; padding: 5px 10px; border-radius: 15px; font-size: 12px; font-weight: bold; margin: 3px; }
        .copy-badge-tersedia { background: #d4edda; color: #155724; }
        .copy-badge-dipinjam { background: #f8d7da; color: #721c24; }
        @media (max-width: 768px) { .sidebar { left: -260px; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h4>📚 Perpustakaan</h4><p>SMK Islam Insan Mulia</p></div>
        <div class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/dashboard" class="menu-item"><i class="fas fa-tachometer-alt"></i><span>Dashboard</span></a>
            <a href="${pageContext.request.contextPath}/books/data" class="menu-item"><i class="fas fa-book"></i><span>Data Buku</span></a>
            <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item"><i class="fas fa-plus-circle"></i><span>Tambah Buku</span></a>
            <a href="${pageContext.request.contextPath}/students/data" class="menu-item"><i class="fas fa-users"></i><span>Data Siswa</span></a>
            <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item"><i class="fas fa-user-plus"></i><span>Tambah Siswa</span></a>
            <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item"><i class="fas fa-hand-holding-heart"></i><span>Peminjaman</span></a>
            <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item"><i class="fas fa-undo-alt"></i><span>Pengembalian</span></a>
            <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item"><i class="fas fa-history"></i><span>Riwayat</span></a>
            <a href="${pageContext.request.contextPath}/logout" class="menu-item" onclick="return confirm('Yakin ingin logout?')"><i class="fas fa-sign-out-alt"></i><span>Logout</span></a>
        </div>
    </div>
    
    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title"><i class="fas fa-copy me-2"></i>Manajemen Copy Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i> Berikut adalah daftar semua copy buku yang tersedia di perpustakaan.
                <strong>Format ID Copy:</strong> C001, C002, dst - Setiap copy memiliki ID unik.
            </div>
            
            <div class="table-responsive">
                <table class="table table-bordered table-hover">
                    <thead class="table-dark">
                        <tr><th>Copy ID</th><th>Judul Buku</th><th>Barcode</th><th>Lokasi</th><th>Nomor Panggil</th><th>Status</th><th>Aksi</th></tr>
                    </thead>
                    <tbody>
                        <c:forEach var="copy" items="${copies}" varStatus="status">
                            <tr>
                                <td><span class="badge bg-secondary">${copy.id}</span></td>
                                <td>${copy.bookTitle}</td>
                                <td>${copy.barcode}</td>
                                <td>${copy.location}</td>
                                <td>${copy.callNumber}</td>
                                <td>
                                    <span class="copy-badge copy-badge-${copy.status == 'Tersedia' ? 'tersedia' : 'dipinjam'}">
                                        <i class="fas ${copy.status == 'Tersedia' ? 'fa-check-circle' : 'fa-ban'}"></i> ${copy.status}
                                    </span>
                                </td>
                                <td>
                                    <c:if test="${copy.status == 'Tersedia'}">
                                        <a href="${pageContext.request.contextPath}/borrowings/peminjaman?copyId=${copy.id}" class="btn btn-sm btn-primary">
                                            <i class="fas fa-hand-holding-heart"></i> Pinjam
                                        </a>
                                    </c:if>
                                    <c:if test="${copy.status == 'Dipinjam'}">
                                        <button class="btn btn-sm btn-secondary" disabled><i class="fas fa-clock"></i> Dipinjam</button>
                                    </c:if>
                                 </td>
                             </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
            
            <div class="mt-3">
                <h6><i class="fas fa-chart-bar me-2"></i>Statistik Copy Buku</h6>
                <div class="row">
                    <div class="col-md-4">
                        <div class="alert alert-success">Tersedia: ${availableCount}</div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-danger">Dipinjam: ${borrowedCount}</div>
                    </div>
                    <div class="col-md-4">
                        <div class="alert alert-info">Total Copy: ${totalCopies}</div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>