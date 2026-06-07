<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pencarian Buku - Perpustakaan</title>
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
        .result-card { background: white; border-radius: 10px; padding: 15px; margin-bottom: 15px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); transition: transform 0.3s; }
        .result-card:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(0,0,0,0.1); }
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
            <div class="page-title"><i class="fas fa-search me-2"></i>Pencarian Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="search-container">
            <form action="${pageContext.request.contextPath}/books/search" method="get">
                <div class="row">
                    <div class="col-md-10">
                        <input type="text" name="keyword" class="form-control form-control-lg" 
                               placeholder="Cari judul buku, penulis, atau ISBN..." value="${keyword}">
                    </div>
                    <div class="col-md-2">
                        <button type="submit" class="btn btn-primary btn-lg w-100">
                            <i class="fas fa-search"></i> Cari
                        </button>
                    </div>
                </div>
                <div class="mt-3">
                    <div class="row">
                        <div class="col-md-3"><input type="text" name="filterTitle" class="form-control" placeholder="Filter Judul"></div>
                        <div class="col-md-3"><input type="text" name="filterAuthor" class="form-control" placeholder="Filter Penulis"></div>
                        <div class="col-md-3"><input type="text" name="filterTahun" class="form-control" placeholder="Filter Tahun"></div>
                        <div class="col-md-3"><input type="text" name="filterPenerbit" class="form-control" placeholder="Filter Penerbit"></div>
                    </div>
                </div>
            </form>
        </div>
        
        <div class="result-container">
            <c:choose>
                <c:when test="${empty books}">
                    <div class="alert alert-info text-center">
                        <i class="fas fa-info-circle fa-2x mb-2 d-block"></i>
                        <h5>Tidak ada buku ditemukan</h5>
                        <p>Coba dengan kata kunci lain atau <a href="${pageContext.request.contextPath}/books/tambah">tambah buku baru</a></p>
                    </div>
                </c:when>
                <c:otherwise>
                    <h5 class="mb-3"><i class="fas fa-book"></i> Hasil Pencarian (${books.size()} buku)</h5>
                    <c:forEach var="book" items="${books}">
                        <div class="result-card">
                            <div class="row">
                                <div class="col-md-2">
                                    <c:choose>
                                        <c:when test="${not empty book.cover}">
                                            <img src="${pageContext.request.contextPath}/${book.cover}" style="width: 80px; height: 110px; object-fit: cover; border-radius: 5px;">
                                        </c:when>
                                        <c:otherwise>
                                            <div style="width: 80px; height: 110px; background: #ddd; display: flex; align-items: center; justify-content: center; border-radius: 5px;">📚</div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="col-md-7">
                                    <h5><a href="${pageContext.request.contextPath}/books/detail?id=${book.id}" class="text-decoration-none">${book.title}</a></h5>
                                    <p class="text-muted mb-1"><i class="fas fa-user"></i> ${book.author}</p>
                                    <p class="text-muted mb-1"><i class="fas fa-building"></i> ${book.penerbit} (${book.tahun})</p>
                                    <p><span class="badge bg-secondary">${book.isbn}</span></p>
                                </div>
                                <div class="col-md-3 text-end">
                                    <p><strong>Stok:</strong> ${book.ketersediaan} copy</p>
                                    <c:if test="${book.ketersediaan > 0}">
                                        <a href="${pageContext.request.contextPath}/borrowings/peminjaman?bookId=${book.id}" class="btn btn-primary btn-sm">
                                            <i class="fas fa-hand-holding-heart"></i> Pinjam
                                        </a>
                                    </c:if>
                                    <a href="${pageContext.request.contextPath}/books/detail?id=${book.id}" class="btn btn-info btn-sm">
                                        <i class="fas fa-eye"></i> Detail
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>