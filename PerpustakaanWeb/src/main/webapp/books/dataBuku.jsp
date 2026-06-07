<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Data Buku - Perpustakaan</title>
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
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .btn-sm { margin: 0 2px; }
        .sortable {
            cursor: pointer;
            user-select: none;
        }
        .sortable i {
            margin-left: 5px;
            font-size: 0.8rem;
        }
        .pagination-nav {
            margin-top: 20px;
            display: flex;
            justify-content: flex-end;
            align-items: center;
            gap: 10px;
        }
        .pagination-nav .page-info {
            margin-right: 15px;
            color: #6c757d;
        }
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
            <div class="page-title"><i class="fas fa-book me-2"></i>Data Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <div class="row mb-3 align-items-center">
                <div class="col-md-6">
                    <input type="text" id="bookSearch" class="form-control" placeholder="Cari judul buku, penulis, atau ISBN...">
                </div>
                <div class="col-md-6 text-end">
                    <a href="${pageContext.request.contextPath}/books/tambah" class="btn btn-primary"><i class="fas fa-plus"></i> Tambah Buku Baru</a>
                </div>
            </div>
            
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="bookTable">
                    <thead class="table-dark">
                        <tr>
                            <th class="sortable" data-sort="id">No <i class="fas fa-sort"></i></th>
                            <th class="sortable" data-sort="title">Judul Buku <i class="fas fa-sort"></i></th>
                            <th class="sortable" data-sort="author">Penulis <i class="fas fa-sort"></i></th>
                            <th class="sortable" data-sort="isbn">ISBN <i class="fas fa-sort"></i></th>
                            <th class="sortable" data-sort="stok">Stok <i class="fas fa-sort"></i></th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody id="bookTableBody">
                        <tr><td colspan="6" class="text-center">Memuat data...</td></tr>
                    </tbody>
                </table>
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
        
        // Data buku dari server (JSTL)
        var allBooks = [
            <c:forEach var="book" items="${books}" varStatus="status">
            {
                id: ${book.id},
                title: "${fn:escapeXml(book.title)}",
                author: "${fn:escapeXml(book.author)}",
                isbn: "${fn:escapeXml(book.isbn)}",
                stok: ${book.ketersediaan}
            }<c:if test="${not status.last}">,</c:if>
            </c:forEach>
        ];
        
        // State
        var filteredBooks = [];
        var currentPage = 1;
        var rowsPerPage = 10;
        var currentSort = { column: null, direction: 'asc' };
        
        // Escape HTML
        function escapeHtml(str) {
            if (!str) return '';
            return str.replace(/[&<>]/g, function(m) {
                if (m === '&') return '&amp;';
                if (m === '<') return '&lt;';
                if (m === '>') return '&gt;';
                return m;
            });
        }
        
        // Render tabel berdasarkan halaman dan data terfilter
        function renderTable() {
            var tbody = document.getElementById('bookTableBody');
            if (!tbody) return;
            
            var start = (currentPage - 1) * rowsPerPage;
            var end = start + rowsPerPage;
            var pageData = filteredBooks.slice(start, end);
            
            tbody.innerHTML = '';
            if (pageData.length === 0) {
                var emptyRow = document.createElement('tr');
                emptyRow.innerHTML = '<td colspan="6" class="text-center">Tidak ada data buku</td>';
                tbody.appendChild(emptyRow);
            } else {
                for (var i = 0; i < pageData.length; i++) {
                    var b = pageData[i];
                    var rowNumber = start + i + 1;  // Nomor urut tampilan (1,2,3,...)
                    var row = document.createElement('tr');
                    row.innerHTML = 
                        '<td>' + rowNumber + '</td>' +
                        '<td>' + escapeHtml(b.title) + '</td>' +
                        '<td>' + escapeHtml(b.author) + '</td>' +
                        '<td>' + escapeHtml(b.isbn) + '</td>' +
                        '<td>' + b.stok + '</td>' +
                        '<td>' +
                            '<a href="' + contextPath + '/books/detail?id=' + b.id + '" class="btn btn-sm btn-info" title="Detail"><i class="fas fa-eye"></i></a> ' +
                            '<a href="' + contextPath + '/books/edit?id=' + b.id + '" class="btn btn-sm btn-warning" title="Edit"><i class="fas fa-edit"></i></a> ' +
                            '<a href="' + contextPath + '/books/hapus?id=' + b.id + '" class="btn btn-sm btn-danger" onclick="return confirm(\'Yakin ingin menghapus?\')" title="Hapus"><i class="fas fa-trash"></i></a>' +
                        '</td>';
                    tbody.appendChild(row);
                }
            }
            
            // Update pagination info
            var totalFiltered = filteredBooks.length;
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
        
        // Filter data berdasarkan kata kunci
        function applyFilter() {
            var searchBox = document.getElementById('bookSearch');
            var keyword = searchBox.value.trim().toLowerCase();
            if (keyword === '') {
                filteredBooks = allBooks.slice();
            } else {
                filteredBooks = [];
                for (var i = 0; i < allBooks.length; i++) {
                    var b = allBooks[i];
                    if (b.title.toLowerCase().indexOf(keyword) !== -1 ||
                        b.author.toLowerCase().indexOf(keyword) !== -1 ||
                        (b.isbn && b.isbn.toLowerCase().indexOf(keyword) !== -1)) {
                        filteredBooks.push(b);
                    }
                }
            }
            if (currentSort.column !== null) {
                applySorting(currentSort.column, currentSort.direction);
            } else {
                currentPage = 1;
                renderTable();
            }
        }
        
        // Sorting data
        function applySorting(column, direction) {
            var sortKey = column;
            var isNumeric = (sortKey === 'id' || sortKey === 'stok');
            filteredBooks.sort(function(a, b) {
                var aVal = a[sortKey];
                var bVal = b[sortKey];
                if (isNumeric) {
                    aVal = parseFloat(aVal) || 0;
                    bVal = parseFloat(bVal) || 0;
                    return aVal - bVal;
                } else {
                    aVal = (aVal || '').toLowerCase();
                    bVal = (bVal || '').toLowerCase();
                    if (aVal < bVal) return -1;
                    if (aVal > bVal) return 1;
                    return 0;
                }
            });
            if (direction === 'desc') {
                filteredBooks.reverse();
            }
            currentPage = 1;
            renderTable();
        }
        
        // Inisialisasi event sorting pada header
        function initSorting() {
            var headers = document.querySelectorAll('.sortable');
            for (var i = 0; i < headers.length; i++) {
                headers[i].addEventListener('click', (function(header) {
                    return function() {
                        var sortType = header.getAttribute('data-sort');
                        var newDirection = 'asc';
                        if (currentSort.column === sortType && currentSort.direction === 'asc') {
                            newDirection = 'desc';
                        }
                        currentSort = { column: sortType, direction: newDirection };
                        // Update icon
                        var allHeaders = document.querySelectorAll('.sortable');
                        for (var j = 0; j < allHeaders.length; j++) {
                            var icon = allHeaders[j].querySelector('i');
                            if (icon) icon.className = 'fas fa-sort';
                        }
                        var icon = header.querySelector('i');
                        icon.className = (newDirection === 'asc' ? 'fas fa-sort-up' : 'fas fa-sort-down');
                        applySorting(sortType, newDirection);
                    };
                })(headers[i]));
            }
        }
        
        // Inisialisasi tombol pagination
        function initPagination() {
            var prevBtn = document.getElementById('prevPageBtn');
            var nextBtn = document.getElementById('nextPageBtn');
            if (prevBtn) {
                prevBtn.addEventListener('click', function() {
                    if (currentPage > 1) {
                        currentPage--;
                        renderTable();
                    }
                });
            }
            if (nextBtn) {
                nextBtn.addEventListener('click', function() {
                    var totalPages = Math.ceil(filteredBooks.length / rowsPerPage);
                    if (currentPage < totalPages) {
                        currentPage++;
                        renderTable();
                    }
                });
            }
        }
        
        // Jalankan saat halaman siap
        document.addEventListener('DOMContentLoaded', function() {
            if (allBooks.length === 0) {
                document.getElementById('bookTableBody').innerHTML = '<tr><td colspan="6" class="text-center">Belum ada data buku</td></tr>';
                document.getElementById('paginationControls').style.display = 'none';
                return;
            }
            filteredBooks = allBooks.slice();
            renderTable();
            initSorting();
            initPagination();
            var searchBox = document.getElementById('bookSearch');
            if (searchBox) {
                searchBox.addEventListener('keyup', applyFilter);
            }
        });
    </script>
</body>
</html>