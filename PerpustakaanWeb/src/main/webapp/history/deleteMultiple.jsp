<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hapus Banyak Riwayat - Perpustakaan</title>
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
        .table-container { background: white; border-radius: 10px; padding: 20px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .warning-box { background: #fff3cd; border: 1px solid #ffecb5; border-radius: 8px; padding: 15px; margin-bottom: 20px; }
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
            <div class="page-title"><i class="fas fa-trash-alt me-2"></i>Hapus Banyak Riwayat</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="table-container">
            <div class="warning-box">
                <i class="fas fa-exclamation-triangle text-warning fa-2x float-end"></i>
                <h5><i class="fas fa-info-circle"></i> Perhatian!</h5>
                <p>Penghapusan riwayat bersifat permanen dan tidak dapat dikembalikan. Pastikan Anda hanya menghapus riwayat yang tidak diperlukan lagi.</p>
                <p class="mb-0"><strong>Catatan:</strong> Penghapusan riwayat tidak akan mempengaruhi data buku atau data siswa.</p>
            </div>
            
            <div class="row mb-3">
                <div class="col-md-6">
                    <input type="text" id="searchInput" class="form-control" placeholder="Cari riwayat...">
                </div>
                <div class="col-md-6 text-end">
                    <button id="selectAllBtn" class="btn btn-secondary"><i class="fas fa-check-double"></i> Pilih Semua</button>
                    <button id="deselectAllBtn" class="btn btn-secondary"><i class="fas fa-times"></i> Batal Pilih</button>
                    <button id="deleteSelectedBtn" class="btn btn-danger" style="display: none;">
                        <i class="fas fa-trash"></i> Hapus yang Dipilih
                    </button>
                </div>
            </div>
            
            <form action="${pageContext.request.contextPath}/history/deleteMultiple" method="post" id="deleteForm" onsubmit="return confirmDeleteSelected()">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover" id="historyTable">
                        <thead class="table-dark">
                            <tr>
                                <th width="50"><input type="checkbox" id="selectAllCheckbox"></th>
                                <th>ID</th><th>Judul Buku</th><th>Copy ID</th><th>Nama Siswa</th><th>NIS</th>
                                <th>Tanggal Pinjam</th><th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="history" items="${histories}">
                                <tr>
                                    <td><input type="checkbox" name="deleteIds" value="${history.id}" class="deleteCheckbox"></td>
                                    <td>${history.id}</td>
                                    <td>${history.bookTitle}</td>
                                    <td>${history.copyId}</td>
                                    <td>${history.studentName}</td>
                                    <td>${history.studentNis}</td>
                                    <td><fmt:formatDate value="${history.borrowDate}" pattern="dd/MM/yyyy"/></td>
                                    <td>
                                        <span class="badge ${history.status == 'Dikembalikan' ? 'bg-success' : 'bg-warning'}">
                                            ${history.status}
                                        </span>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty histories}">
                                <tr><td colspan="8" class="text-center">Tidak ada data riwayat</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </form>
            
            <div class="text-end mt-3">
                <a href="${pageContext.request.contextPath}/history/riwayat" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Kembali ke Riwayat
                </a>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        const selectAllCheckbox = document.getElementById('selectAllCheckbox');
        const deleteCheckboxes = document.querySelectorAll('.deleteCheckbox');
        const deleteSelectedBtn = document.getElementById('deleteSelectedBtn');
        const selectAllBtn = document.getElementById('selectAllBtn');
        const deselectAllBtn = document.getElementById('deselectAllBtn');
        
        function updateDeleteButton() {
            const checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
            deleteSelectedBtn.style.display = checkedCount > 0 ? 'inline-block' : 'none';
            deleteSelectedBtn.innerHTML = `<i class="fas fa-trash"></i> Hapus \${checkedCount} Riwayat Terpilih`;
        }
        
        function updateSelectAllCheckbox() {
            const total = deleteCheckboxes.length;
            const checked = document.querySelectorAll('.deleteCheckbox:checked').length;
            selectAllCheckbox.checked = total > 0 && checked === total;
            selectAllCheckbox.indeterminate = checked > 0 && checked < total;
        }
        
        selectAllCheckbox.addEventListener('change', function() {
            deleteCheckboxes.forEach(cb => cb.checked = selectAllCheckbox.checked);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        selectAllBtn.addEventListener('click', function() {
            deleteCheckboxes.forEach(cb => cb.checked = true);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        deselectAllBtn.addEventListener('click', function() {
            deleteCheckboxes.forEach(cb => cb.checked = false);
            updateDeleteButton();
            updateSelectAllCheckbox();
        });
        
        deleteCheckboxes.forEach(cb => {
            cb.addEventListener('change', function() {
                updateDeleteButton();
                updateSelectAllCheckbox();
            });
        });
        
        function confirmDeleteSelected() {
            const checkedCount = document.querySelectorAll('.deleteCheckbox:checked').length;
            if (checkedCount === 0) {
                alert('Pilih minimal satu riwayat untuk dihapus!');
                return false;
            }
            return confirm(`Yakin ingin menghapus ${checkedCount} riwayat yang dipilih? Tindakan ini tidak dapat dibatalkan.`);
        }
        
        document.getElementById('searchInput').addEventListener('keyup', function() {
            const searchText = this.value.toLowerCase();
            const rows = document.querySelectorAll('#historyTable tbody tr');
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchText) ? '' : 'none';
            });
        });
        
        updateDeleteButton();
        updateSelectAllCheckbox();
    </script>
</body>
</html>