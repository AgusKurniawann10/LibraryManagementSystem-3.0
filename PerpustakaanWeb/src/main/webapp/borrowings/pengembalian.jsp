<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pengembalian Buku - Perpustakaan</title>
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
        .btn-back { background: #6c757d; color: white; border: none; padding: 10px 20px; border-radius: 5px; cursor: pointer; transition: all 0.3s; }
        .btn-back:hover { background: #5a6268; transform: translateY(-2px); }
        .borrowing-card { background: white; border-radius: 10px; padding: 15px; margin-bottom: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .pagination-nav { margin-top: 20px; display: flex; justify-content: flex-end; align-items: center; gap: 10px; }
        .pagination-nav .page-info { margin-right: 15px; color: #6c757d; }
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
            <div class="page-title"><i class="fas fa-undo-alt me-2"></i>Pengembalian Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="container-fluid">
            <!-- Pencarian -->
            <div class="row mb-3">
                <div class="col-md-6">
                    <input type="text" id="searchInput" class="form-control" placeholder="Cari judul buku, nama siswa, atau NIS...">
                </div>
            </div>
            
            <div id="borrowingsContainer">
                <!-- Card akan diisi JavaScript -->
            </div>
            
            <div class="pagination-nav" id="paginationControls" style="display: none;">
                <span class="page-info">Menampilkan <span id="startEntry">0</span> - <span id="endEntry">0</span> dari <span id="totalEntries">0</span> data</span>
                <button class="btn btn-sm btn-outline-primary" id="prevPageBtn" disabled><i class="fas fa-chevron-left"></i> Sebelumnya</button>
                <span class="mx-1">Halaman <span id="currentPage">1</span></span>
                <button class="btn btn-sm btn-outline-primary" id="nextPageBtn">Selanjutnya <i class="fas fa-chevron-right"></i></button>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        var contextPath = "${pageContext.request.contextPath}";
        
        // ========== Membangun array data dengan aman ==========
        // Hindari penggunaan EL di dalam template literals, kita buat array dari server
        var allBorrowings = [
            <c:forEach var="b" items="${activeBorrowings}" varStatus="status">
            {
                copyId: "<c:out value='${b.copyId}' />",
                bookTitle: "<c:out value='${b.bookTitle}' />",
                copyBarcode: "<c:out value='${b.copyBarcode}' />",
                studentName: "<c:out value='${b.studentName}' />",
                studentNis: "<c:out value='${b.studentNis}' />",
                borrowDate: ${b.borrowDate != null ? b.borrowDate.time : 'null'},
                dueDate: ${b.dueDate != null ? b.dueDate.time : 'null'},
                isOverdue: ${now.time gt b.dueDate.time}
            }<c:if test="${not status.last}">,</c:if>
            </c:forEach>
        ];
        
        console.log("Jumlah peminjaman aktif:", allBorrowings.length);
        
        var filteredBorrowings = [];
        var currentPage = 1;
        var rowsPerPage = 10;
        
        function formatDate(timestamp) {
            if (!timestamp) return '-';
            var date = new Date(timestamp);
            return date.toLocaleString('id-ID', { day:'2-digit', month:'2-digit', year:'numeric', hour:'2-digit', minute:'2-digit' });
        }
        
        function escapeHtml(str) {
            if (!str) return '';
            return str.replace(/[&<>]/g, function(m) {
                if (m === '&') return '&amp;';
                if (m === '<') return '&lt;';
                if (m === '>') return '&gt;';
                return m;
            });
        }
        
        function renderCards() {
            var container = document.getElementById('borrowingsContainer');
            var start = (currentPage - 1) * rowsPerPage;
            var end = start + rowsPerPage;
            var pageData = filteredBorrowings.slice(start, end);
            
            container.innerHTML = '';
            if (pageData.length === 0) {
                container.innerHTML = '<div class="alert alert-success text-center"><h5>Tidak ada buku yang sedang dipinjam</h5></div>';
            } else {
                for (var i = 0; i < pageData.length; i++) {
                    var b = pageData[i];
                    var cardHtml = '<div class="borrowing-card">' +
                        '<div class="row align-items-center">' +
                        '<div class="col-md-5">' +
                        '<h5>' + escapeHtml(b.bookTitle) + '</h5>' +
                        '<p>Copy ID: ' + escapeHtml(b.copyId) + ' | Barcode: ' + escapeHtml(b.copyBarcode) + '<br>' +
                        'Peminjam: ' + escapeHtml(b.studentName) + ' (' + escapeHtml(b.studentNis) + ')</p>' +
                        '</div>' +
                        '<div class="col-md-3">' +
                        '<p>Tanggal Pinjam:<br>' + formatDate(b.borrowDate) + '</p>' +
                        '<p>Jatuh Tempo:<br>' + formatDate(b.dueDate) + '</p>' +
                        '</div>' +
                        '<div class="col-md-2">' +
                        (b.isOverdue ? '<span class="badge bg-danger">Terlambat!</span>' : '') +
                        '</div>' +
                        '<div class="col-md-2 text-end">' +
                        '<form action="' + contextPath + '/borrowings/pengembalian" method="post" onsubmit="return confirm(\'Yakin ingin mengembalikan?\')">' +
                        '<input type="hidden" name="copyId" value="' + escapeHtml(b.copyId) + '">' +
                        '<button type="submit" class="btn btn-success"><i class="fas fa-check-circle"></i> Kembalikan</button>' +
                        '</form>' +
                        '</div>' +
                        '</div>' +
                        '</div>';
                    container.innerHTML += cardHtml;
                }
            }
            
            // Update pagination info
            var totalFiltered = filteredBorrowings.length;
            var totalPages = Math.ceil(totalFiltered / rowsPerPage);
            var paginationDiv = document.getElementById('paginationControls');
            if (totalPages <= 1) {
                paginationDiv.style.display = 'none';
            } else {
                paginationDiv.style.display = 'flex';
            }
            document.getElementById('totalEntries').innerText = totalFiltered;
            document.getElementById('currentPage').innerText = currentPage;
            var startEntry = totalFiltered === 0 ? 0 : (currentPage - 1) * rowsPerPage + 1;
            var endEntry = Math.min(currentPage * rowsPerPage, totalFiltered);
            document.getElementById('startEntry').innerText = startEntry;
            document.getElementById('endEntry').innerText = endEntry;
            document.getElementById('prevPageBtn').disabled = (currentPage === 1);
            document.getElementById('nextPageBtn').disabled = (currentPage === totalPages || totalPages === 0);
        }
        
        function applyFilter() {
            var keyword = document.getElementById('searchInput').value.trim().toLowerCase();
            if (keyword === '') {
                filteredBorrowings = allBorrowings.slice();
            } else {
                filteredBorrowings = [];
                for (var i = 0; i < allBorrowings.length; i++) {
                    var b = allBorrowings[i];
                    var haystack = (b.bookTitle + ' ' + b.studentName + ' ' + b.studentNis).toLowerCase();
                    if (haystack.indexOf(keyword) !== -1) {
                        filteredBorrowings.push(b);
                    }
                }
            }
            currentPage = 1;
            renderCards();
        }
        
        function initPagination() {
            var prevBtn = document.getElementById('prevPageBtn');
            var nextBtn = document.getElementById('nextPageBtn');
            if (prevBtn) {
                prevBtn.addEventListener('click', function() {
                    if (currentPage > 1) {
                        currentPage--;
                        renderCards();
                    }
                });
            }
            if (nextBtn) {
                nextBtn.addEventListener('click', function() {
                    var totalPages = Math.ceil(filteredBorrowings.length / rowsPerPage);
                    if (currentPage < totalPages) {
                        currentPage++;
                        renderCards();
                    }
                });
            }
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            if (allBorrowings.length === 0) {
                document.getElementById('borrowingsContainer').innerHTML = '<div class="alert alert-success text-center"><h5>Tidak ada buku yang sedang dipinjam</h5></div>';
                document.getElementById('paginationControls').style.display = 'none';
                return;
            }
            filteredBorrowings = allBorrowings.slice();
            renderCards();
            initPagination();
            var searchBox = document.getElementById('searchInput');
            if (searchBox) {
                searchBox.addEventListener('keyup', applyFilter);
            }
        });
    </script>
</body>
</html>