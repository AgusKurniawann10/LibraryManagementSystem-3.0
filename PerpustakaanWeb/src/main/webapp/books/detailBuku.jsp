<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detail Buku - Perpustakaan</title>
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
        .detail-container { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .book-cover { width: 200px; height: 280px; object-fit: cover; border-radius: 10px; box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
        .info-group { margin-bottom: 12px; border-bottom: 1px dashed #eee; padding-bottom: 5px; }
        .info-label { font-weight: bold; color: #2c3e50; width: 180px; display: inline-block; }
        .info-value { color: #555; }
        .section-title { background: #f8f9fa; padding: 8px 12px; border-radius: 6px; margin-top: 20px; margin-bottom: 15px; font-weight: bold; color: #2c3e50; border-left: 4px solid #007bff; }
        .copy-card { border: 1px solid #dee2e6; border-radius: 8px; padding: 15px; margin-bottom: 15px; background: #f8f9fa; }
        .copy-status-tersedia { color: #28a745; font-weight: bold; }
        .copy-status-dipinjam { color: #dc3545; font-weight: bold; }
        .copy-status-rusak { color: #ffc107; font-weight: bold; }
        .copy-status-hilang { color: #6c757d; font-weight: bold; }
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
            <div class="page-title"><i class="fas fa-book me-2"></i>Detail Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="detail-container">
            <div class="row">
                <div class="col-md-3 text-center">
                    <c:choose>
                        <c:when test="${not empty book.cover}">
                            <img src="${pageContext.request.contextPath}/${book.cover}" class="book-cover">
                        </c:when>
                        <c:otherwise>
                            <div class="book-cover d-flex align-items-center justify-content-center bg-light">📚</div>
                        </c:otherwise>
                    </c:choose>
                </div>
                <div class="col-md-9">
                    <h2 class="mb-3">${book.title}</h2>
                    <hr>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="info-group"><span class="info-label">ID Buku:</span><span class="info-value">${book.id}</span></div>
                            <div class="info-group"><span class="info-label">Penulis:</span><span class="info-value">${book.author}</span></div>
                            <div class="info-group"><span class="info-label">Co-Penulis:</span><span class="info-value">${book.coAuthor}</span></div>
                            <div class="info-group"><span class="info-label">Seri:</span><span class="info-value">${book.seri}</span></div>
                            <div class="info-group"><span class="info-label">Edisi:</span><span class="info-value">${book.edition}</span></div>
                            <div class="info-group"><span class="info-label">ISBN:</span><span class="info-value">${book.isbn}</span></div>
                            <div class="info-group"><span class="info-label">Penerbit:</span><span class="info-value">${book.penerbit}</span></div>
                            <div class="info-group"><span class="info-label">Tahun Terbit:</span><span class="info-value">${book.tahun}</span></div>
                            <div class="info-group"><span class="info-label">Bahasa:</span><span class="info-value">${book.bahasa}</span></div>
                        </div>
                        <div class="col-md-6">
                            <div class="info-group"><span class="info-label">Klasifikasi:</span><span class="info-value">${book.klasifikasi}</span></div>
                            <div class="info-group"><span class="info-label">Nomor Panggil:</span><span class="info-value">${book.noPanggil}</span></div>
                            <div class="info-group"><span class="info-label">Tipe Buku:</span><span class="info-value">${book.tipe}</span></div>
                            <div class="info-group"><span class="info-label">Tipe Isi:</span><span class="info-value">${book.tipeIsi}</span></div>
                            <div class="info-group"><span class="info-label">Tipe Media:</span><span class="info-value">${book.tipeMedia}</span></div>
                            <div class="info-group"><span class="info-label">Tipe Pembawa:</span><span class="info-value">${book.tipePembawa}</span></div>
                            <div class="info-group"><span class="info-label">Subjek:</span><span class="info-value">${book.subjek}</span></div>
                            <div class="info-group"><span class="info-label">Stok:</span><span class="info-value">${book.ketersediaan}</span></div>
                            <div class="info-group"><span class="info-label">Ditambahkan:</span><span class="info-value"><fmt:formatDate value="${book.createdAt}" pattern="dd/MM/yyyy HH:mm"/></span></div>
                        </div>
                    </div>
                    
                    <!-- Informasi tambahan -->
                    <div class="row mt-2">
                        <div class="col-md-6">
                            <div class="info-group"><span class="info-label">Type:</span><span class="info-value">${book.type}</span></div>
                            <div class="info-group"><span class="info-label">Tanggung Jawab:</span><span class="info-value">${book.tanggungJawab}</span></div>
                            <div class="info-group"><span class="info-label">Versi Lain:</span><span class="info-value">${book.versiLain}</span></div>
                        </div>
                        <div class="col-md-6">
                            <div class="info-group"><span class="info-label">Lampiran Berkas:</span>
                                <c:if test="${not empty book.lampiranBerkas}">
                                    <a href="${pageContext.request.contextPath}/${book.lampiranBerkas}" target="_blank" class="btn btn-sm btn-info">
                                        <i class="fas fa-download"></i> Download
                                    </a>
                                </c:if>
                                <c:if test="${empty book.lampiranBerkas}">
                                    <span class="info-value">-</span>
                                </c:if>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            
            <!-- Deskripsi dan teks panjang -->
            <div class="section-title"><i class="fas fa-align-left me-2"></i>Deskripsi</div>
            <p>${book.deskripsi}</p>
            
            <c:if test="${not empty book.infoDetailSpesifik}">
                <div class="section-title"><i class="fas fa-info-circle me-2"></i>Info Detail Spesifik</div>
                <p>${book.infoDetailSpesifik}</p>
            </c:if>
            
            <c:if test="${not empty book.pernyataan}">
                <div class="section-title"><i class="fas fa-quote-left me-2"></i>Pernyataan</div>
                <p>${book.pernyataan}</p>
            </c:if>
            
            <!-- Daftar Copy Buku -->
            <div class="section-title"><i class="fas fa-copy me-2"></i>Daftar Copy Buku</div>
            <div class="row mt-3">
                <c:forEach var="copy" items="${book.copies}">
                    <div class="col-md-6">
                        <div class="copy-card">
                            <div><strong>Copy ID:</strong> ${copy.id}</div>
                            <div><strong>Barcode:</strong> ${copy.barcode}</div>
                            <div><strong>Lokasi:</strong> ${copy.location}</div>
                            <div><strong>Nomor Panggil:</strong> ${copy.callNumber}</div>
                            <div><strong>Status:</strong> 
                                <span class="copy-status-${copy.status == 'Tersedia' ? 'tersedia' : (copy.status == 'Dipinjam' ? 'dipinjam' : (copy.status == 'Rusak' ? 'rusak' : 'hilang'))}">
                                    <i class="fas ${copy.status == 'Tersedia' ? 'fa-check-circle' : (copy.status == 'Dipinjam' ? 'fa-clock' : (copy.status == 'Rusak' ? 'fa-exclamation-triangle' : 'fa-trash-alt'))}"></i> ${copy.status}
                                </span>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                <c:if test="${empty book.copies}">
                    <div class="col-12"><div class="alert alert-warning">Belum ada copy untuk buku ini.</div></div>
                </c:if>
            </div>
            
            <div class="text-end mt-4">
                <a href="${pageContext.request.contextPath}/books/edit?id=${book.id}" class="btn btn-warning"><i class="fas fa-edit"></i> Edit</a>
                <a href="${pageContext.request.contextPath}/books/hapus?id=${book.id}" class="btn btn-danger" onclick="return confirm('Yakin ingin menghapus buku ini?')"><i class="fas fa-trash"></i> Hapus</a>
                <a href="${pageContext.request.contextPath}/books/data" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Kembali</a>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>