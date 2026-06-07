<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detail Riwayat - Perpustakaan</title>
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
        .detail-card { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .info-row { margin-bottom: 15px; padding-bottom: 10px; border-bottom: 1px solid #eee; }
        .info-label { font-weight: bold; width: 180px; display: inline-block; color: #2c3e50; }
        .status-dikembalikan { color: #28a745; font-weight: bold; }
        .status-dipinjam { color: #ffc107; font-weight: bold; }
        .status-terlambat { color: #dc3545; font-weight: bold; }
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
            <div class="page-title"><i class="fas fa-info-circle me-2"></i>Detail Riwayat Peminjaman</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="detail-card">
            <div class="row">
                <div class="col-md-6">
                    <div class="info-row"><span class="info-label">ID Peminjaman:</span> ${history.id}</div>
                    <div class="info-row"><span class="info-label">Judul Buku:</span> ${history.bookTitle}</div>
                    <div class="info-row"><span class="info-label">Copy ID:</span> ${history.copyId}</div>
                    <div class="info-row"><span class="info-label">Barcode:</span> ${history.copyBarcode}</div>
                    <div class="info-row"><span class="info-label">Nama Siswa:</span> ${history.studentName}</div>
                    <div class="info-row"><span class="info-label">NIS:</span> ${history.studentNis}</div>
                </div>
                <div class="col-md-6">
                    <div class="info-row"><span class="info-label">Tanggal Pinjam:</span> <fmt:formatDate value="${history.borrowDate}" pattern="dd/MM/yyyy HH:mm:ss"/></div>
                    <div class="info-row"><span class="info-label">Jatuh Tempo:</span> <fmt:formatDate value="${history.dueDate}" pattern="dd/MM/yyyy HH:mm:ss"/></div>
                    <div class="info-row"><span class="info-label">Tanggal Kembali:</span> 
                        <c:if test="${not empty history.returnDate}"><fmt:formatDate value="${history.returnDate}" pattern="dd/MM/yyyy HH:mm:ss"/></c:if>
                        <c:if test="${empty history.returnDate}">-</c:if>
                    </div>
                    <div class="info-row"><span class="info-label">Status:</span> 
                        <span class="status-${history.status == 'Dikembalikan' ? 'dikembalikan' : (history.status == 'Dipinjam' ? 'dipinjam' : 'terlambat')}">
                            <i class="fas ${history.status == 'Dikembalikan' ? 'fa-check-circle' : (history.status == 'Dipinjam' ? 'fa-clock' : 'fa-exclamation-triangle')}"></i>
                            ${history.status}
                        </span>
                    </div>
                    <div class="info-row"><span class="info-label">Denda:</span> 
                        <c:if test="${history.lateFee > 0}">
                            <span class="text-danger">Rp <fmt:formatNumber value="${history.lateFee}" pattern="#,###"/></span>
                        </c:if>
                        <c:if test="${history.lateFee == 0}">-</c:if>
                    </div>
                </div>
            </div>
            
            <hr>
            <div class="text-end">
                <c:if test="${history.status == 'Dipinjam'}">
                    <form action="${pageContext.request.contextPath}/borrowings/pengembalian" method="post" style="display: inline;" onsubmit="return confirm('Yakin ingin mengembalikan buku ini?')">
                        <input type="hidden" name="copyId" value="${history.copyId}">
                        <button type="submit" class="btn btn-success"><i class="fas fa-undo-alt"></i> Kembalikan Buku</button>
                    </form>
                </c:if>
                <a href="${pageContext.request.contextPath}/history/riwayat" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Kembali ke Riwayat</a>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>