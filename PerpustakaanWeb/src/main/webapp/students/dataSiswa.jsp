<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Data Siswa - Perpustakaan</title>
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
        .sortable { cursor: pointer; user-select: none; }
        .sortable i { margin-left: 5px; font-size: 0.8rem; }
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
            <div class="page-title"><i class="fas fa-users me-2"></i>Data Siswa</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <div class="row mb-3 align-items-center">
                <div class="col-md-6">
                    <input type="text" id="studentSearch" class="form-control" placeholder="Cari NIS atau Nama siswa...">
                </div>
                <div class="col-md-6 text-end">
                    <a href="${pageContext.request.contextPath}/students/import" class="btn btn-success me-2"><i class="fas fa-file-excel"></i> Import Excel</a>
                    <a href="${pageContext.request.contextPath}/students/tambah" class="btn btn-primary"><i class="fas fa-plus"></i> Tambah Siswa</a>
                </div>
            </div>
            
            <div class="table-responsive">
                <table class="table table-bordered table-hover" id="studentTable">
                    <thead class="table-dark">
                        <tr>
                            <th>No</th>
                            <th class="sortable" data-sort="nis">NIS <i class="fas fa-sort"></i></th>
                            <th class="sortable" data-sort="nama">Nama Lengkap <i class="fas fa-sort"></i></th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody id="studentTableBody">
                        <tr><td colspan="4" class="text-center">Memuat data...</td></tr>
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
        
        // Data siswa dari server (kolom jurusan tetap ada di data, tapi tidak ditampilkan)
        var allStudents = [
            <c:forEach var="student" items="${students}" varStatus="status">
            {
                id: ${student.id},
                nis: "${student.nis}",
                nama: "${student.nama}",
                jurusan: "${student.jurusan}"
            }<c:if test="${not status.last}">,</c:if>
            </c:forEach>
        ];
        
        // State
        var filteredStudents = [];
        var currentPage = 1;
        var rowsPerPage = 10;
        var currentSort = { column: null, direction: 'asc' };
        
        function escapeHtml(str) {
            if (!str) return '';
            return str.replace(/[&<>]/g, function(m) {
                if (m === '&') return '&amp;';
                if (m === '<') return '&lt;';
                if (m === '>') return '&gt;';
                return m;
            });
        }
        
        function renderTable() {
            var tbody = document.getElementById('studentTableBody');
            if (!tbody) return;
            
            var start = (currentPage - 1) * rowsPerPage;
            var end = start + rowsPerPage;
            var pageData = filteredStudents.slice(start, end);
            
            tbody.innerHTML = '';
            if (pageData.length === 0) {
                tbody.innerHTML = '<tr><td colspan="4" class="text-center">Tidak ada data siswa</td></tr>';
            } else {
                for (var i = 0; i < pageData.length; i++) {
                    var s = pageData[i];
                    var rowNumber = start + i + 1;
                    var row = document.createElement('tr');
                    row.innerHTML = 
                        '<td>' + rowNumber + '</td>' +
                        '<td>' + escapeHtml(s.nis) + '</td>' +
                        '<td>' + escapeHtml(s.nama) + '</td>' +
                        '<td>' +
                            '<a href="' + contextPath + '/students/edit?id=' + s.id + '" class="btn btn-sm btn-warning" title="Edit"><i class="fas fa-edit"></i></a> ' +
                            '<a href="' + contextPath + '/students/hapus?id=' + s.id + '" class="btn btn-sm btn-danger" onclick="return confirm(\'Yakin ingin menghapus?\')" title="Hapus"><i class="fas fa-trash"></i></a>' +
                        '</td>';
                    tbody.appendChild(row);
                }
            }
            
            // Update pagination
            var totalFiltered = filteredStudents.length;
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
            var searchBox = document.getElementById('studentSearch');
            var keyword = searchBox.value.trim().toLowerCase();
            if (keyword === '') {
                filteredStudents = allStudents.slice();
            } else {
                filteredStudents = [];
                for (var i = 0; i < allStudents.length; i++) {
                    var s = allStudents[i];
                    if (s.nis.toLowerCase().indexOf(keyword) !== -1 || s.nama.toLowerCase().indexOf(keyword) !== -1) {
                        filteredStudents.push(s);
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
        
        function applySorting(column, direction) {
            var sortKey = (column === 'nis' ? 'nis' : 'nama');
            filteredStudents.sort(function(a, b) {
                var aVal = a[sortKey];
                var bVal = b[sortKey];
                // Bandingkan sebagai string
                if (aVal < bVal) return -1;
                if (aVal > bVal) return 1;
                return 0;
            });
            if (direction === 'desc') {
                filteredStudents.reverse();
            }
            currentPage = 1;
            renderTable();
        }
        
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
                    var totalPages = Math.ceil(filteredStudents.length / rowsPerPage);
                    if (currentPage < totalPages) {
                        currentPage++;
                        renderTable();
                    }
                });
            }
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            if (allStudents.length === 0) {
                document.getElementById('studentTableBody').innerHTML = '<tr><td colspan="4" class="text-center">Belum ada data siswa</td></tr>';
                document.getElementById('paginationControls').style.display = 'none';
                return;
            }
            filteredStudents = allStudents.slice();
            renderTable();
            initSorting();
            initPagination();
            var searchBox = document.getElementById('studentSearch');
            if (searchBox) {
                searchBox.addEventListener('keyup', applyFilter);
            }
        });
    </script>
</body>
</html>