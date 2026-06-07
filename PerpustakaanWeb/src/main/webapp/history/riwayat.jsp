<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Riwayat Peminjaman - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; overflow-y: auto; }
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
        .btn-back:hover { background: #5a6268; }
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .btn-delete-bulk { background: #dc3545; color: white; border: none; padding: 8px 15px; border-radius: 5px; cursor: pointer; display: none; }
        .btn-delete-bulk:hover { background: #c82333; }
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
            <div class="page-title"><i class="fas fa-history me-2"></i>Riwayat Peminjaman</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <c:if test="${not empty param.success}"><div class="alert alert-success">${param.success}</div></c:if>
            <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
            
            <div class="row mb-3">
                <div class="col-md-4">
                    <input type="text" id="searchHistory" class="form-control" placeholder="Cari riwayat...">
                </div>
                <div class="col-md-8 text-end">
                    <button id="selectAllBtn" class="btn btn-secondary"><i class="fas fa-check-double"></i> Pilih Semua</button>
                    <button id="deselectAllBtn" class="btn btn-secondary"><i class="fas fa-times"></i> Batal Pilih</button>
                    <button id="deleteSelectedBtn" class="btn-delete-bulk"><i class="fas fa-trash"></i> Hapus yang Dipilih</button>
                </div>
            </div>
            
            <form id="deleteForm" action="${pageContext.request.contextPath}/history/deleteMultiple" method="post">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover" id="historyTable">
                        <thead class="table-dark">
                            <tr>
                                <th width="50"><input type="checkbox" id="selectAllCheckbox"></th>
                                <th>No</th>   <!-- Diubah dari ID menjadi No, tanpa sorting -->
                                <th class="sortable" data-sort="bookTitle">Judul Buku <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="copyId">Copy ID <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="studentNis">NIS <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="studentName">Nama Siswa <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="borrowDate">Tanggal Pinjam <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="dueDate">Jatuh Tempo <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="returnDate">Tanggal Kembali <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="status">Status <i class="fas fa-sort"></i></th>
                                <th class="sortable" data-sort="lateFee">Denda <i class="fas fa-sort"></i></th>
                                <th>Aksi</th>
                            </tr>
                        </thead>
                        <tbody id="historyTableBody">
                            <!-- Data akan diisi oleh JavaScript -->
                        </tbody>
                    </table>
                </div>
            </form>
            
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
        
        // Data riwayat dari server
        var allHistories = [
            <c:forEach var="h" items="${histories}" varStatus="status">
            {
                id: ${h.id},
                bookTitle: "${fn:escapeXml(h.bookTitle)}",
                copyId: "${fn:escapeXml(h.copyId)}",
                studentNis: "${fn:escapeXml(h.studentNis)}",
                studentName: "${fn:escapeXml(h.studentName)}",
                borrowDate: ${h.borrowDate != null ? h.borrowDate.time : 'null'},
                dueDate: ${h.dueDate != null ? h.dueDate.time : 'null'},
                returnDate: ${h.returnDate != null ? h.returnDate.time : 'null'},
                status: "${h.status}",
                lateFee: ${h.lateFee}
            }<c:if test="${not status.last}">,</c:if>
            </c:forEach>
        ];
        
        // Helper functions
        function formatDate(timestamp) {
            if (!timestamp) return '-';
            var date = new Date(timestamp);
            return date.toLocaleString('id-ID', {
                day: '2-digit', month: '2-digit', year: 'numeric',
                hour: '2-digit', minute: '2-digit'
            });
        }
        
        function formatRupiah(amount) {
            return 'Rp ' + amount.toLocaleString('id-ID');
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
        
        // State
        var filteredHistories = [];
        var currentPage = 1;
        var rowsPerPage = 10;
        var currentSort = { column: null, direction: 'asc' };
        
        function renderTable() {
            var tbody = document.getElementById('historyTableBody');
            if (!tbody) return;
            
            var start = (currentPage - 1) * rowsPerPage;
            var end = start + rowsPerPage;
            var pageData = filteredHistories.slice(start, end);
            
            tbody.innerHTML = '';
            if (pageData.length === 0) {
                var emptyRow = document.createElement('tr');
                emptyRow.innerHTML = '<td colspan="12" class="text-center">Tidak ada data riwayat<\/td>';
                tbody.appendChild(emptyRow);
            } else {
                for (var i = 0; i < pageData.length; i++) {
                    var h = pageData[i];
                    var rowNumber = start + i + 1;   // nomor urut tampilan
                    var statusBadge = (h.status === 'Dikembalikan') ? 'bg-success' : 'bg-warning';
                    var row = document.createElement('tr');
                    row.innerHTML = 
                        '<td><input type="checkbox" name="deleteIds" value="' + h.id + '" class="deleteCheckbox"><\/td>' +
                        '<td>' + rowNumber + '<\/td>' +   // tampilkan nomor urut, bukan id asli
                        '<td>' + escapeHtml(h.bookTitle) + '<\/td>' +
                        '<td>' + escapeHtml(h.copyId) + '<\/td>' +
                        '<td>' + escapeHtml(h.studentNis) + '<\/td>' +
                        '<td>' + escapeHtml(h.studentName) + '<\/td>' +
                        '<td>' + formatDate(h.borrowDate) + '<\/td>' +
                        '<td>' + formatDate(h.dueDate) + '<\/td>' +
                        '<td>' + (h.returnDate ? formatDate(h.returnDate) : '-') + '<\/td>' +
                        '<td><span class="badge ' + statusBadge + '">' + escapeHtml(h.status) + '<\/span><\/td>' +
                        '<td>' + formatRupiah(h.lateFee) + '<\/td>' +
                        '<td><a href="' + contextPath + '/history/hapus?id=' + h.id + '" class="btn btn-sm btn-danger" onclick="return confirm(\'Yakin ingin menghapus riwayat ini?\')"><i class="fas fa-trash"></i> Hapus<\/a><\/td>';
                    tbody.appendChild(row);
                }
            }
            
            var totalFiltered = filteredHistories.length;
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
            
            attachCheckboxEvents();
        }
        
        function attachCheckboxEvents() {
            var selectAllCheckbox = document.getElementById('selectAllCheckbox');
            var deleteCheckboxes = document.querySelectorAll('.deleteCheckbox');
            var deleteSelectedBtn = document.getElementById('deleteSelectedBtn');
            var selectAllBtn = document.getElementById('selectAllBtn');
            var deselectAllBtn = document.getElementById('deselectAllBtn');
            
            function updateDeleteButton() {
                var checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
                if (checkedCount > 0) {
                    deleteSelectedBtn.style.display = 'inline-block';
                    deleteSelectedBtn.innerHTML = '<i class="fas fa-trash"></i> Hapus ' + checkedCount + ' Riwayat Terpilih';
                } else {
                    deleteSelectedBtn.style.display = 'none';
                }
            }
            
            function updateSelectAllCheckbox() {
                var total = deleteCheckboxes.length;
                var checked = document.querySelectorAll('.deleteCheckbox:checked').length;
                if (total > 0 && checked === total) {
                    selectAllCheckbox.checked = true;
                    selectAllCheckbox.indeterminate = false;
                } else if (checked > 0 && checked < total) {
                    selectAllCheckbox.checked = false;
                    selectAllCheckbox.indeterminate = true;
                } else {
                    selectAllCheckbox.checked = false;
                    selectAllCheckbox.indeterminate = false;
                }
            }
            
            if (selectAllCheckbox) {
                selectAllCheckbox.onchange = function() {
                    deleteCheckboxes.forEach(cb => cb.checked = selectAllCheckbox.checked);
                    updateDeleteButton();
                    updateSelectAllCheckbox();
                };
            }
            if (selectAllBtn) {
                selectAllBtn.onclick = function() {
                    deleteCheckboxes.forEach(cb => cb.checked = true);
                    updateDeleteButton();
                    updateSelectAllCheckbox();
                };
            }
            if (deselectAllBtn) {
                deselectAllBtn.onclick = function() {
                    deleteCheckboxes.forEach(cb => cb.checked = false);
                    updateDeleteButton();
                    updateSelectAllCheckbox();
                };
            }
            deleteCheckboxes.forEach(cb => {
                cb.onchange = function() {
                    updateDeleteButton();
                    updateSelectAllCheckbox();
                };
            });
            if (deleteSelectedBtn) {
                deleteSelectedBtn.onclick = function() {
                    var checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
                    if (checkedCount === 0) {
                        alert('Pilih minimal satu riwayat untuk dihapus!');
                        return;
                    }
                    if (confirm('Yakin ingin menghapus ' + checkedCount + ' riwayat yang dipilih?')) {
                        document.getElementById('deleteForm').submit();
                    }
                };
            }
            updateDeleteButton();
            updateSelectAllCheckbox();
        }
        
        function applyFilter() {
            var searchBox = document.getElementById('searchHistory');
            var keyword = searchBox.value.trim().toLowerCase();
            if (keyword === '') {
                filteredHistories = allHistories.slice();
            } else {
                filteredHistories = [];
                for (var i = 0; i < allHistories.length; i++) {
                    var h = allHistories[i];
                    var haystack = (h.bookTitle + ' ' + h.copyId + ' ' + h.studentNis + ' ' + h.studentName + ' ' + h.status).toLowerCase();
                    if (haystack.indexOf(keyword) !== -1) {
                        filteredHistories.push(h);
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
            var isNumeric = (column === 'id' || column === 'lateFee' || column === 'borrowDate' || column === 'dueDate' || column === 'returnDate');
            filteredHistories.sort(function(a, b) {
                var aVal = a[column];
                var bVal = b[column];
                if (isNumeric) {
                    aVal = (aVal === null || aVal === undefined) ? 0 : aVal;
                    bVal = (bVal === null || bVal === undefined) ? 0 : bVal;
                    return aVal - bVal;
                } else {
                    aVal = (aVal || '').toString().toLowerCase();
                    bVal = (bVal || '').toString().toLowerCase();
                    if (aVal < bVal) return -1;
                    if (aVal > bVal) return 1;
                    return 0;
                }
            });
            if (direction === 'desc') filteredHistories.reverse();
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
                    var totalPages = Math.ceil(filteredHistories.length / rowsPerPage);
                    if (currentPage < totalPages) {
                        currentPage++;
                        renderTable();
                    }
                });
            }
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            if (allHistories.length === 0) {
                document.getElementById('historyTableBody').innerHTML = '<tr><td colspan="12" class="text-center">Belum ada riwayat peminjaman<\/td><\/tr>';
                document.getElementById('paginationControls').style.display = 'none';
                return;
            }
            filteredHistories = allHistories.slice();
            renderTable();
            initSorting();
            initPagination();
            var searchBox = document.getElementById('searchHistory');
            if (searchBox) {
                searchBox.addEventListener('keyup', applyFilter);
            }
        });
    </script>
</body>
</html>