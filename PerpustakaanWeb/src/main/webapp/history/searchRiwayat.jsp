<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pencarian Riwayat - Perpustakaan</title>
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
        .search-container { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); margin-bottom: 20px; }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .filter-group { display: inline-block; margin-right: 10px; }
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
            <div class="page-title"><i class="fas fa-search me-2"></i>Pencarian Riwayat Peminjaman</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="search-container">
            <form action="${pageContext.request.contextPath}/history/search" method="get" id="searchForm">
                <div class="row">
                    <div class="col-md-6">
                        <input type="text" name="keyword" class="form-control form-control-lg" 
                               placeholder="Cari berdasarkan judul buku, nama siswa, atau NIS..." 
                               value="${param.keyword}">
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary btn-lg w-100">
                            <i class="fas fa-search"></i> Cari
                        </button>
                    </div>
                    <div class="col-md-2">
                        <button type="button" class="btn btn-secondary btn-lg w-100" onclick="resetSearch()">
                            <i class="fas fa-undo"></i> Reset
                        </button>
                    </div>
                    <div class="col-md-2">
                        <button type="button" class="btn btn-info btn-lg w-100" onclick="exportToExcel()">
                            <i class="fas fa-file-excel"></i> Export Excel
                        </button>
                    </div>
                </div>
            </form>
            
            <div class="row mt-3">
                <div class="col-md-12">
                    <div class="filter-group">
                        <select class="form-select" id="statusFilter" onchange="filterByStatus()">
                            <option value="">Semua Status</option>
                            <option value="Dipinjam">Dipinjam</option>
                            <option value="Dikembalikan">Dikembalikan</option>
                            <option value="Terlambat">Terlambat</option>
                        </select>
                    </div>
                    <div class="filter-group">
                        <input type="date" id="dateFrom" class="form-control" placeholder="Dari Tanggal" style="width: 150px; display: inline-block;" onchange="filterByDate()">
                    </div>
                    <div class="filter-group">
                        <input type="date" id="dateTo" class="form-control" placeholder="Sampai Tanggal" style="width: 150px; display: inline-block;" onchange="filterByDate()">
                    </div>
                </div>
            </div>
        </div>
        
        <div class="table-container">
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="historyTable">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th><th>Judul Buku</th><th>Copy ID</th><th>Nama Siswa</th><th>NIS</th>
                            <th>Tanggal Pinjam</th><th>Jatuh Tempo</th><th>Tanggal Kembali</th><th>Status</th><th>Denda</th><th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty histories}">
                                <tr><td colspan="11" class="text-center">Tidak ada data riwayat ditemukan</td></tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="history" items="${histories}">
                                    <tr data-status="${history.status}" data-borrow-date="<fmt:formatDate value="${history.borrowDate}" pattern="yyyy-MM-dd"/>">
                                        <td>${history.id}</td>
                                        <td>${history.bookTitle}</td>
                                        <td>${history.copyId}</td>
                                        <td>${history.studentName}</td>
                                        <td>${history.studentNis}</td>
                                        <td><fmt:formatDate value="${history.borrowDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                        <td><fmt:formatDate value="${history.dueDate}" pattern="dd/MM/yyyy HH:mm"/></td>
                                        <td>
                                            <c:if test="${not empty history.returnDate}">
                                                <fmt:formatDate value="${history.returnDate}" pattern="dd/MM/yyyy HH:mm"/>
                                            </c:if>
                                            <c:if test="${empty history.returnDate}">-</c:if>
                                        </td>
                                        <td>
                                            <span class="badge ${history.status == 'Dikembalikan' ? 'bg-success' : (history.status == 'Dipinjam' ? 'bg-warning' : 'bg-danger')}">
                                                ${history.status}
                                            </span>
                                        </td>
                                        <td>${history.lateFee > 0 ? 'Rp ' + history.lateFee : '-'}</td>
                                        <td>
                                            <a href="${pageContext.request.contextPath}/history/detail?id=${history.id}" class="btn btn-sm btn-info">
                                                <i class="fas fa-eye"></i>
                                            </a>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://cdn.sheetjs.com/xlsx-0.20.2/package/dist/xlsx.full.min.js"></script>
    <script>
        function resetSearch() {
            window.location.href = '${pageContext.request.contextPath}/history/riwayat';
        }
        
        function filterByStatus() {
            const status = document.getElementById('statusFilter').value;
            const rows = document.querySelectorAll('#historyTable tbody tr');
            rows.forEach(row => {
                if (status === '' || row.getAttribute('data-status') === status) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            });
        }
        
        function filterByDate() {
            const dateFrom = document.getElementById('dateFrom').value;
            const dateTo = document.getElementById('dateTo').value;
            const rows = document.querySelectorAll('#historyTable tbody tr');
            
            rows.forEach(row => {
                const borrowDate = row.getAttribute('data-borrow-date');
                let show = true;
                if (dateFrom && borrowDate < dateFrom) show = false;
                if (dateTo && borrowDate > dateTo) show = false;
                row.style.display = show ? '' : 'none';
            });
        }
        
        function exportToExcel() {
            const table = document.getElementById('historyTable');
            const wb = XLSX.utils.book_new();
            const ws = XLSX.utils.table_to_sheet(table, { raw: true });
            XLSX.utils.book_append_sheet(wb, ws, 'Riwayat Peminjaman');
            XLSX.writeFile(wb, `riwayat_peminjaman_${new Date().toISOString().slice(0,19)}.xlsx`);
        }
    </script>
</body>
</html>