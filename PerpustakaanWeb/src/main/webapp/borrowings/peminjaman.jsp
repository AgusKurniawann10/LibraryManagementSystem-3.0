<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Peminjaman Buku - Perpustakaan</title>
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
        .form-container { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .book-card { border: 1px solid #ddd; border-radius: 8px; padding: 15px; margin-bottom: 15px; cursor: pointer; transition: all 0.3s; }
        .book-card:hover { background: #f8f9fa; border-color: #007bff; }
        .copy-item { margin-left: 25px; padding: 8px; border-left: 2px solid #ddd; margin-top: 5px; }
        .copy-checkbox { margin-right: 10px; }
        .search-box { margin-bottom: 20px; }
        .selected-count { position: fixed; bottom: 20px; right: 20px; background: #28a745; color: white; padding: 10px 20px; border-radius: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.2); z-index: 1000; }
        .toggle-copies { cursor: pointer; transition: 0.3s; }
        .toggle-copies:hover { color: #007bff; }
        .pagination-copies, .pagination-books {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
            margin-top: 20px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        .pagination-copies button, .pagination-books button {
            background: #007bff;
            color: white;
            border: none;
            padding: 5px 12px;
            border-radius: 5px;
            cursor: pointer;
        }
        .pagination-copies button:disabled, .pagination-books button:disabled {
            background: #cccccc;
            cursor: not-allowed;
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
            <div class="page-title"><i class="fas fa-hand-holding-heart me-2"></i>Peminjaman Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>

        <div class="form-container">
            <c:if test="${not empty param.error}"><div class="alert alert-danger">${param.error}</div></c:if>
            <c:if test="${not empty param.success}"><div class="alert alert-success">${param.success}</div></c:if>

            <form id="borrowForm" action="${pageContext.request.contextPath}/borrowings/peminjaman" method="post">
                <div class="mb-4">
                    <label class="form-label">NIS Siswa *</label>
                    <input type="text" name="nis" id="nis" class="form-control" placeholder="Masukkan NIS siswa" required>
                    <div class="form-text">Pastikan NIS siswa sudah terdaftar di sistem</div>
                </div>

                <div class="mb-4">
                    <label class="form-label">Cari Buku</label>
                    <input type="text" id="searchBook" class="form-control" placeholder="Cari judul buku, penulis, atau ISBN...">
                </div>

                <div class="mb-4">
                    <label class="form-label">Pilih Buku dan Copy yang Akan Dipinjam *</label>
                    <div id="booksContainer"></div>
                    <div id="paginationBooks" class="pagination-books" style="display: none;"></div>
                </div>

                <button type="submit" class="btn btn-primary btn-lg" id="submitBtn" disabled>
                    <i class="fas fa-hand-holding-heart"></i> Proses Peminjaman
                </button>
            </form>
        </div>
    </div>

    <div class="selected-count" id="selectedCount" style="display: none;">
        <i class="fas fa-check-circle"></i> <span id="count">0</span> copy dipilih
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Data dari server (JSTL)
        var allBooks = [
            <c:forEach var="book" items="${books}" varStatus="status">
            {
                id: ${book.id},
                title: "${fn:escapeXml(book.title)}",
                author: "${fn:escapeXml(book.author)}",
                availableCount: ${availableCountMap[book.id]}
            }<c:if test="${not status.last}">,</c:if>
            </c:forEach>
        ];
        
        var currentBookPage = 1;
        var booksPerPage = 5;
        var filteredBooks = [];
        var booksCopies = {};
        var copyPagination = {};
        var selectedCopies = [];
        
        function escapeHtml(str) {
            if (!str) return '';
            return str.replace(/[&<>]/g, function(m) {
                if (m === '&') return '&amp;';
                if (m === '<') return '&lt;';
                if (m === '>') return '&gt;';
                return m;
            });
        }
        
        async function loadCopiesData(bookId) {
            if (booksCopies[bookId]) return;
            try {
                const response = await fetch('${pageContext.request.contextPath}/api/books/' + bookId + '/copies');
                if (!response.ok) throw new Error('HTTP ' + response.status);
                const copies = await response.json();
                booksCopies[bookId] = copies;
                copyPagination[bookId] = { currentPage: 1, itemsPerPage: 5 };
            } catch (error) {
                console.error('Error loading copies for book ' + bookId, error);
                booksCopies[bookId] = [];
            }
        }
        
        function renderCopies(bookId, container) {
            const copies = booksCopies[bookId];
            if (!copies || copies.length === 0) {
                container.innerHTML = '<div class="alert alert-warning">Belum ada copy untuk buku ini.</div>';
                return;
            }
            const pag = copyPagination[bookId];
            const start = (pag.currentPage - 1) * pag.itemsPerPage;
            const end = start + pag.itemsPerPage;
            const pageCopies = copies.slice(start, end);
            const totalPages = Math.ceil(copies.length / pag.itemsPerPage);
            
            let html = '<div class="row">';
            pageCopies.forEach(copy => {
                const isAvailable = (copy.status === 'Tersedia');
                html += `
                    <div class="col-md-6">
                        <div class="copy-item">
                            <input type="checkbox" name="selectedCopies" value="\${copy.id}" class="copy-checkbox" data-copy-id="\${copy.id}" \${!isAvailable ? 'disabled' : ''}>
                            <strong>Copy ID:</strong> \${copy.id || '-'} | 
                            <strong>Barcode:</strong> \${copy.barcode || '-'} | 
                            <strong>Lokasi:</strong> \${copy.location || '-'} |
                            <strong>Status:</strong> <span class="badge \${isAvailable ? 'bg-success' : 'bg-danger'}">\${copy.status || 'Tersedia'}</span>
                        </div>
                    </div>
                `;
            });
            html += '</div>';
            if (totalPages > 1) {
                html += `
                    <div class="pagination-copies">
                        <button class="prev-copy-page" data-book-id="\${bookId}">« Sebelumnya</button>
                        <span>Halaman \${pag.currentPage} dari \${totalPages}</span>
                        <button class="next-copy-page" data-book-id="\${bookId}">Selanjutnya »</button>
                    </div>
                `;
            }
            container.innerHTML = html;
            
            const prevBtn = container.querySelector('.prev-copy-page');
            const nextBtn = container.querySelector('.next-copy-page');
            if (prevBtn) prevBtn.disabled = (pag.currentPage === 1);
            if (nextBtn) nextBtn.disabled = (pag.currentPage === totalPages);
            
            container.querySelectorAll('.copy-checkbox').forEach(cb => {
                cb.addEventListener('change', updateSelectedCount);
            });
            if (prevBtn) {
                prevBtn.addEventListener('click', (e) => {
                    e.stopPropagation();
                    const bid = parseInt(prevBtn.getAttribute('data-book-id'));
                    if (copyPagination[bid] && copyPagination[bid].currentPage > 1) {
                        copyPagination[bid].currentPage--;
                        renderCopies(bid, container);
                    }
                });
            }
            if (nextBtn) {
                nextBtn.addEventListener('click', (e) => {
                    e.stopPropagation();
                    const bid = parseInt(nextBtn.getAttribute('data-book-id'));
                    const total = Math.ceil(booksCopies[bid].length / copyPagination[bid].itemsPerPage);
                    if (copyPagination[bid] && copyPagination[bid].currentPage < total) {
                        copyPagination[bid].currentPage++;
                        renderCopies(bid, container);
                    }
                });
            }
        }
        
        function renderBooks() {
            const start = (currentBookPage - 1) * booksPerPage;
            const end = start + booksPerPage;
            const pageBooks = filteredBooks.slice(start, end);
            const container = document.getElementById('booksContainer');
            const totalPages = Math.ceil(filteredBooks.length / booksPerPage);
            
            let html = '';
            for (let i = 0; i < pageBooks.length; i++) {
                let b = pageBooks[i];
                html += `
                    <div class="book-card" data-book-id="\${b.id}" data-book-title="\${escapeHtml(b.title)}">
                        <div class="d-flex justify-content-between align-items-center">
                            <div>
                                <strong><i class="fas fa-book"></i> \${escapeHtml(b.title)}</strong>
                                <br>
                                <small class="text-muted">Penulis: \${escapeHtml(b.author)} | Stok Tersedia: 
                                    <span class="available-count" data-book-id="\${b.id}">\${b.availableCount}</span>
                                </small>
                            </div>
                            <i class="fas fa-chevron-down toggle-copies"></i>
                        </div>
                        <div class="copies-container" style="display: none; margin-top: 10px;"></div>
                    </div>
                `;
            }
            if (pageBooks.length === 0) {
                html = '<div class="alert alert-warning">Tidak ada buku yang sesuai.</div>';
            }
            container.innerHTML = html;
            
            // Pasang event listener untuk toggle copies
            document.querySelectorAll('.book-card').forEach(card => {
                const bookId = parseInt(card.dataset.bookId);
                const copiesContainer = card.querySelector('.copies-container');
                const toggleBtn = card.querySelector('.toggle-copies');
                toggleBtn.addEventListener('click', async (e) => {
                    e.stopPropagation();
                    if (copiesContainer.style.display === 'none') {
                        copiesContainer.style.display = 'block';
                        if (!booksCopies[bookId]) {
                            await loadCopiesData(bookId);
                        }
                        renderCopies(bookId, copiesContainer);
                        toggleBtn.className = 'fas fa-chevron-up toggle-copies';
                    } else {
                        copiesContainer.style.display = 'none';
                        toggleBtn.className = 'fas fa-chevron-down toggle-copies';
                    }
                });
            });
            
            // Pagination buku
            const paginationDiv = document.getElementById('paginationBooks');
            if (totalPages <= 1) {
                paginationDiv.style.display = 'none';
            } else {
                paginationDiv.style.display = 'flex';
                paginationDiv.innerHTML = `
                    <button class="prev-book-page">« Sebelumnya</button>
                    <span>Halaman ${currentBookPage} dari ${totalPages}</span>
                    <button class="next-book-page">Selanjutnya »</button>
                `;
                const prevBtn = paginationDiv.querySelector('.prev-book-page');
                const nextBtn = paginationDiv.querySelector('.next-book-page');
                prevBtn.disabled = (currentBookPage === 1);
                nextBtn.disabled = (currentBookPage === totalPages);
                prevBtn.addEventListener('click', () => {
                    if (currentBookPage > 1) {
                        currentBookPage--;
                        renderBooks();
                    }
                });
                nextBtn.addEventListener('click', () => {
                    if (currentBookPage < totalPages) {
                        currentBookPage++;
                        renderBooks();
                    }
                });
            }
        }
        
        function updateSelectedCount() {
            const checkboxes = document.querySelectorAll('.copy-checkbox:checked');
            selectedCopies = Array.from(checkboxes).map(cb => cb.value);
            const count = selectedCopies.length;
            document.getElementById('count').textContent = count;
            document.getElementById('selectedCount').style.display = count > 0 ? 'block' : 'none';
            document.getElementById('submitBtn').disabled = (count === 0);
            if (count > 0) {
                document.getElementById('submitBtn').innerHTML = `<i class="fas fa-hand-holding-heart"></i> Pinjam ${count} Buku Terpilih`;
            } else {
                document.getElementById('submitBtn').innerHTML = '<i class="fas fa-hand-holding-heart"></i> Proses Peminjaman';
            }
        }
        
        function applyFilter() {
            const keyword = document.getElementById('searchBook').value.trim().toLowerCase();
            if (keyword === '') {
                filteredBooks = [...allBooks];
            } else {
                filteredBooks = allBooks.filter(b => 
                    b.title.toLowerCase().includes(keyword) || 
                    b.author.toLowerCase().includes(keyword)
                );
            }
            currentBookPage = 1;
            renderBooks();
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            filteredBooks = [...allBooks];
            renderBooks();
            document.getElementById('searchBook').addEventListener('keyup', applyFilter);
            document.getElementById('borrowForm').addEventListener('submit', function(e) {
                const nis = document.getElementById('nis').value.trim();
                if (!nis) {
                    alert('Masukkan NIS siswa!');
                    e.preventDefault();
                    return;
                }
                const selected = document.querySelectorAll('.copy-checkbox:checked').length;
                if (selected === 0) {
                    alert('Pilih minimal satu copy buku untuk dipinjam!');
                    e.preventDefault();
                    return;
                }
            });
        });
    </script>
</body>
</html>