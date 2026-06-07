<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pilih Copy Buku - Perpustakaan</title>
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
        .copy-card { border: 1px solid #dee2e6; border-radius: 10px; padding: 15px; margin-bottom: 15px; background: #f8f9fa; transition: all 0.3s; cursor: pointer; }
        .copy-card:hover { background: #e9ecef; transform: translateY(-2px); }
        .copy-card.selected { background: #d4edda; border-color: #28a745; }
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
            <div class="page-title"><i class="fas fa-copy me-2"></i>Pilih Copy Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="container-fluid">
            <div class="alert alert-info">
                <i class="fas fa-info-circle"></i> <strong>Buku:</strong> ${book.title} | <strong>Stok Tersedia:</strong> ${availableCopies.size()} copy
            </div>
            
            <form action="${pageContext.request.contextPath}/borrowings/peminjaman" method="post" id="borrowForm">
                <input type="hidden" name="nis" value="${param.nis}">
                
                <div class="row">
                    <c:forEach var="copy" items="${availableCopies}">
                        <div class="col-md-6">
                            <div class="copy-card" onclick="toggleCopy('${copy.id}')" data-copy-id="${copy.id}">
                                <div class="form-check">
                                    <input type="checkbox" name="selectedCopies" value="${copy.id}" class="form-check-input" id="copy_${copy.id}">
                                    <label class="form-check-label" for="copy_${copy.id}">
                                        <strong><i class="fas fa-copy"></i> Copy ID: ${copy.id}</strong>
                                    </label>
                                </div>
                                <div class="ms-4 mt-2">
                                    <p class="mb-1"><strong>Barcode:</strong> ${copy.barcode}</p>
                                    <p class="mb-1"><strong>Lokasi:</strong> ${copy.location}</p>
                                    <p><strong>Nomor Panggil:</strong> ${copy.callNumber}</p>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
                
                <c:if test="${empty availableCopies}">
                    <div class="alert alert-warning text-center">
                        <i class="fas fa-exclamation-triangle"></i> Tidak ada copy buku yang tersedia untuk dipinjam
                    </div>
                </c:if>
                
                <div class="mt-3">
                    <button type="submit" class="btn btn-primary btn-lg" id="submitBtn" disabled>
                        <i class="fas fa-hand-holding-heart"></i> Pinjam Buku Terpilih
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let selectedCount = 0;
        const submitBtn = document.getElementById('submitBtn');
        
        function toggleCopy(copyId) {
            const checkbox = document.getElementById('copy_' + copyId);
            const card = document.querySelector(`.copy-card[data-copy-id="${copyId}"]`);
            checkbox.checked = !checkbox.checked;
            
            if (checkbox.checked) {
                card.classList.add('selected');
                selectedCount++;
            } else {
                card.classList.remove('selected');
                selectedCount--;
            }
            
            submitBtn.disabled = selectedCount === 0;
            submitBtn.innerHTML = selectedCount > 0 ? 
                `<i class="fas fa-hand-holding-heart"></i> Pinjam ${selectedCount} Buku Terpilih` : 
                '<i class="fas fa-hand-holding-heart"></i> Pinjam Buku Terpilih';
        }
        
        document.querySelectorAll('.copy-card').forEach(card => {
            const copyId = card.getAttribute('data-copy-id');
            const checkbox = document.getElementById('copy_' + copyId);
            if (checkbox.checked) {
                card.classList.add('selected');
                selectedCount++;
            }
        });
        
        if (selectedCount > 0) {
            submitBtn.disabled = false;
            submitBtn.innerHTML = `<i class="fas fa-hand-holding-heart"></i> Pinjam ${selectedCount} Buku Terpilih`;
        }
    </script>
</body>
</html>