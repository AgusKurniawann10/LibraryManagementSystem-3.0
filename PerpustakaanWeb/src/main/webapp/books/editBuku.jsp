<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Buku - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f4f6f9; }
        .sidebar { position: fixed; left: 0; top: 0; height: 100%; width: 260px; background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%); color: white; z-index: 1000; overflow-y: auto; }
        .sidebar-header { padding: 20px; text-align: center; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar-header h4 { margin: 0; font-size: 1.2rem; }
        .sidebar-header p { font-size: 0.8rem; opacity: 0.8; }
        .sidebar-menu .menu-item { padding: 12px 25px; display: flex; align-items: center; gap: 12px; color: white; text-decoration: none; transition: all 0.3s; }
        .sidebar-menu .menu-item:hover { background: rgba(255,255,255,0.1); padding-left: 30px; }
        .main-content { margin-left: 260px; padding: 20px; }
        .top-navbar { background: white; padding: 15px 25px; border-radius: 10px; margin-bottom: 25px; display: flex; justify-content: space-between; align-items: center; box-shadow: 0 2px 5px rgba(0,0,0,0.05); }
        .page-title { font-size: 1.5rem; font-weight: bold; color: #2c3e50; }
        .btn-back { background: #6c757d; color: white; border: none; padding: 8px 20px; border-radius: 6px; transition: all 0.3s; }
        .btn-back:hover { background: #5a6268; transform: translateY(-2px); }
        .form-container { background: white; border-radius: 12px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
        .form-section { margin-bottom: 35px; border-bottom: 1px solid #e9ecef; padding-bottom: 20px; }
        .form-section h5 { font-weight: 600; margin-bottom: 20px; color: #2c3e50; }
        .copy-card { background: #fff; border-radius: 12px; margin-bottom: 20px; border: 1px solid #e0e6ed; box-shadow: 0 2px 6px rgba(0,0,0,0.03); transition: all 0.2s; position: relative; overflow: hidden; }
        .copy-card:hover { box-shadow: 0 5px 15px rgba(0,0,0,0.08); border-color: #cbd5e1; }
        .copy-card .card-header { background: #f8fafc; padding: 12px 20px; border-bottom: 1px solid #e9ecef; display: flex; justify-content: space-between; align-items: center; }
        .copy-card .card-header h6 { margin: 0; font-weight: 600; color: #0f172a; }
        .copy-card .card-body { padding: 20px; }
        .remove-copy { background: #dc3545; color: white; border: none; border-radius: 30px; width: 32px; height: 32px; font-size: 14px; transition: all 0.2s; }
        .remove-copy:hover { background: #bb2d3b; transform: scale(1.05); }
        .btn-add-copy { background: #0d6efd; color: white; border: none; padding: 8px 18px; border-radius: 30px; font-weight: 500; margin-bottom: 20px; transition: all 0.2s; }
        .btn-add-copy:hover { background: #0b5ed7; transform: translateY(-2px); }
        .form-label { font-weight: 500; color: #334155; margin-bottom: 6px; }
        .form-control, .form-select { border-radius: 8px; border: 1px solid #cbd5e1; padding: 8px 12px; }
        .form-control:focus, .form-select:focus { border-color: #0d6efd; box-shadow: 0 0 0 0.2rem rgba(13,110,253,0.15); }
        .alert { border-radius: 10px; }
        @media (max-width: 768px) { .sidebar { left: -260px; } .main-content { margin-left: 0; } }
    </style>
</head>
<body>
    <div class="sidebar">
        <div class="sidebar-header"><h4>📚 Perpustakaan</h4><p>SMK Islam Insan Mulia</p></div>
        <div class="sidebar-menu">
            <a href="${pageContext.request.contextPath}/dashboard" class="menu-item"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            <a href="${pageContext.request.contextPath}/books/data" class="menu-item"><i class="fas fa-book"></i> Data Buku</a>
            <a href="${pageContext.request.contextPath}/books/tambah" class="menu-item"><i class="fas fa-plus-circle"></i> Tambah Buku</a>
            <a href="${pageContext.request.contextPath}/students/data" class="menu-item"><i class="fas fa-users"></i> Data Siswa</a>
            <a href="${pageContext.request.contextPath}/students/tambah" class="menu-item"><i class="fas fa-user-plus"></i> Tambah Siswa</a>
            <a href="${pageContext.request.contextPath}/borrowings/peminjaman" class="menu-item"><i class="fas fa-hand-holding-heart"></i> Peminjaman</a>
            <a href="${pageContext.request.contextPath}/borrowings/pengembalian" class="menu-item"><i class="fas fa-undo-alt"></i> Pengembalian</a>
            <a href="${pageContext.request.contextPath}/history/riwayat" class="menu-item"><i class="fas fa-history"></i> Riwayat</a>
            <a href="${pageContext.request.contextPath}/logout" class="menu-item"><i class="fas fa-sign-out-alt"></i> Logout</a>
        </div>
    </div>

    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title"><i class="fas fa-edit me-2"></i>Edit Buku</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left me-1"></i> Kembali ke Dashboard</button>
        </div>

        <div class="form-container">
            <c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>

            <form id="editBookForm" action="${pageContext.request.contextPath}/books/edit" method="post" enctype="multipart/form-data">
                <input type="hidden" name="id" value="${book.id}">
                <input type="hidden" name="existingCover" value="${book.cover}">
                <input type="hidden" name="existingLampiran" value="${book.lampiranBerkas}">

                <!-- Informasi Dasar Buku (sama) -->
                <div class="form-section">
                    <h5><i class="fas fa-info-circle me-2"></i>Informasi Dasar Buku</h5>
                    <div class="row g-3">
                        <!-- (semua field buku seperti sebelumnya, tidak diubah) -->
                        <div class="col-md-6"><label class="form-label">Judul Buku *</label><input type="text" name="title" class="form-control" value="${book.title}" required></div>
                        <div class="col-md-6"><label class="form-label">Penulis *</label><input type="text" name="author" class="form-control" value="${book.author}" required></div>
                        <div class="col-md-6"><label class="form-label">Co-Penulis</label><input type="text" name="coAuthor" class="form-control" value="${book.coAuthor}"></div>
                        <div class="col-md-6"><label class="form-label">Seri</label><input type="text" name="seri" class="form-control" value="${book.seri}"></div>
                        <div class="col-md-6"><label class="form-label">No. Panggil</label><input type="text" name="noPanggil" class="form-control" value="${book.noPanggil}"></div>
                        <div class="col-md-6"><label class="form-label">Edisi</label><input type="text" name="edition" class="form-control" value="${book.edition}"></div>
                        <div class="col-md-6"><label class="form-label">ISBN</label><input type="text" name="isbn" class="form-control" value="${book.isbn}"></div>
                        <div class="col-md-6"><label class="form-label">Penerbit</label><input type="text" name="penerbit" class="form-control" value="${book.penerbit}"></div>
                        <div class="col-md-6"><label class="form-label">Tahun Terbit</label><input type="number" name="tahun" class="form-control" value="${book.tahun}"></div>
                        <div class="col-md-6"><label class="form-label">Tipe Isi</label><input type="text" name="tipeIsi" class="form-control" value="${book.tipeIsi}"></div>
                        <div class="col-md-6"><label class="form-label">Tipe Media</label><input type="text" name="tipeMedia" class="form-control" value="${book.tipeMedia}"></div>
                        <div class="col-md-6"><label class="form-label">Tipe Pembawa</label><input type="text" name="tipePembawa" class="form-control" value="${book.tipePembawa}"></div>
                        <div class="col-md-6"><label class="form-label">Subjek</label><input type="text" name="subjek" class="form-control" value="${book.subjek}"></div>
                        <div class="col-md-6"><label class="form-label">Bahasa</label><input type="text" name="bahasa" class="form-control" value="${book.bahasa}"></div>
                        <div class="col-md-6"><label class="form-label">Tipe Buku</label>
                            <select name="tipe" class="form-select">
                                <option value="Buku Teks" ${book.tipe == 'Buku Teks' ? 'selected' : ''}>Buku Teks</option>
                                <option value="Novel" ${book.tipe == 'Novel' ? 'selected' : ''}>Novel</option>
                                <option value="Referensi" ${book.tipe == 'Referensi' ? 'selected' : ''}>Referensi</option>
                            </select>
                        </div>
                        <div class="col-md-6"><label class="form-label">Klasifikasi</label><input type="text" name="klasifikasi" class="form-control" value="${book.klasifikasi}"></div>
                        <div class="col-md-12"><label class="form-label">Deskripsi</label><textarea name="deskripsi" class="form-control" rows="3">${book.deskripsi}</textarea></div>
                        <div class="col-md-12"><label class="form-label">Info Detail Spesifik</label><textarea name="infoDetailSpesifik" class="form-control" rows="2">${book.infoDetailSpesifik}</textarea></div>
                        <div class="col-md-12"><label class="form-label">Pernyataan</label><textarea name="pernyataan" class="form-control" rows="2">${book.pernyataan}</textarea></div>
                        <div class="col-md-6"><label class="form-label">Type</label><input type="text" name="type" class="form-control" value="${book.type}"></div>
                        <div class="col-md-6"><label class="form-label">Tanggung Jawab</label><input type="text" name="tanggungJawab" class="form-control" value="${book.tanggungJawab}"></div>
                        <div class="col-md-6"><label class="form-label">Versi Lain</label><input type="text" name="versiLain" class="form-control" value="${book.versiLain}"></div>
                    </div>
                </div>

                <!-- Cover & Lampiran -->
                <div class="form-section">
                    <h5><i class="fas fa-image me-2"></i>Cover & Lampiran</h5>
                    <div class="row g-3">
                        <div class="col-md-6"><label class="form-label">Cover Baru</label><input type="file" name="cover" class="form-control" accept="image/*"></div>
                        <c:if test="${not empty book.cover}">
                            <div class="col-md-6"><img src="${pageContext.request.contextPath}/${book.cover}" style="width:120px; height:auto; border-radius:8px; border:1px solid #dee2e6;"></div>
                        </c:if>
                        <div class="col-md-6"><label class="form-label">Lampiran Berkas</label><input type="file" name="lampiranBerkas" class="form-control"></div>
                        <c:if test="${not empty book.lampiranBerkas}">
                            <div class="col-md-6"><a href="${pageContext.request.contextPath}/${book.lampiranBerkas}" target="_blank" class="btn btn-sm btn-info"><i class="fas fa-download"></i> Lihat Lampiran</a></div>
                        </c:if>
                        <div class="col-md-6"><label class="form-label">Stok (jumlah copy tersedia)</label><input type="text" class="form-control" value="${book.ketersediaan}" readonly></div>
                    </div>
                </div>

                <!-- Data Copies Buku -->
                <div class="form-section">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h5 class="mb-0"><i class="fas fa-copy me-2"></i>Data Copies Buku</h5>
                        <button type="button" class="btn-add-copy" onclick="addCopyRow()"><i class="fas fa-plus me-1"></i> Tambah Copy Baru</button>
                    </div>
                    <div id="copiesContainer">
                        <c:forEach var="copy" items="${book.copies}">
                            <div class="copy-card" data-copy-id="${copy.id}">
                                <input type="hidden" name="copyId" value="${copy.id}">
                                <div class="card-header">
                                    <h6><i class="fas fa-fingerprint me-2"></i>Copy ID: ${copy.id}</h6>
                                    <c:if test="${copy.status != 'Dipinjam'}">
                                        <button type="button" class="remove-copy" onclick="removeCopy(this)" title="Hapus Copy"><i class="fas fa-trash-alt"></i></button>
                                    </c:if>
                                </div>
                                <div class="card-body">
                                    <div class="row g-3">
                                        <div class="col-md-4"><label class="form-label">Lokasi</label><input type="text" name="location_${copy.id}" value="${copy.location}" class="form-control" placeholder="Lokasi rak"></div>
                                        <div class="col-md-4"><label class="form-label">Call Number</label><input type="text" name="callNumber_${copy.id}" value="${copy.callNumber}" class="form-control" placeholder="Call number"></div>
                                        <div class="col-md-4"><label class="form-label">Barcode *</label><input type="text" name="barcode_${copy.id}" value="${copy.barcode}" class="form-control" required></div>
                                        <div class="col-md-4"><label class="form-label">Status</label>
                                            <input type="text" class="form-control" value="${copy.status}" readonly>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </c:forEach>
                    </div>
                    <c:if test="${empty book.copies}">
                        <div id="noCopiesMsg" class="alert alert-warning">Belum ada copy untuk buku ini. Klik tombol "Tambah Copy Baru" untuk menambahkan.</div>
                    </c:if>
                </div>

                <div class="text-end">
                    <button type="submit" class="btn btn-primary px-4"><i class="fas fa-save me-2"></i> Update Buku</button>
                    <a href="${pageContext.request.contextPath}/books/data" class="btn btn-secondary px-4">Batal</a>
                </div>
            </form>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        let copyCounter = ${book.copies.size()};
        const container = document.getElementById('copiesContainer');
        const noCopiesMsg = document.getElementById('noCopiesMsg');
        
        function addCopyRow() {
            copyCounter++;
            const newIndex = copyCounter;
            const html = `
                <div class="copy-card" data-copy-id="new_${newIndex}">
                    <input type="hidden" name="copyId" value="new_${newIndex}">
                    <div class="card-header">
                        <h6><i class="fas fa-plus-circle me-2"></i>Copy Baru</h6>
                        <button type="button" class="remove-copy" onclick="removeCopy(this)" title="Hapus Copy"><i class="fas fa-trash-alt"></i></button>
                    </div>
                    <div class="card-body">
                        <div class="row g-3">
                            <div class="col-md-3">
                                <label class="form-label">Copy ID</label>
                                <input type="text" name="copyId_new_${newIndex}" class="form-control" placeholder="Akan digenerate otomatis" readonly>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Lokasi</label>
                                <input type="text" name="location_new_${newIndex}" class="form-control">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Call Number</label>
                                <input type="text" name="callNumber_new_${newIndex}" class="form-control">
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Barcode *</label>
                                <input type="text" name="barcode_new_${newIndex}" class="form-control" required>
                            </div>
                            <div class="col-md-3">
                                <label class="form-label">Status</label>
                                <!-- Status untuk copy baru hanya "Tersedia" (tidak bisa diubah) -->
                                <input type="text" class="form-control" value="Tersedia" readonly>
                                <!-- Kirim nilai status secara hidden ke server -->
                                <input type="hidden" name="status_new_${newIndex}" value="Tersedia">
                            </div>
                        </div>
                    </div>
                </div>
            `;
            container.insertAdjacentHTML('beforeend', html);
            if (noCopiesMsg) noCopiesMsg.style.display = 'none';
        }
        
        function removeCopy(btn) {
            if (confirm('Yakin ingin menghapus copy ini? Data peminjaman terkait akan di-set NULL (tetap tersimpan di riwayat).')) {
                const card = btn.closest('.copy-card');
                const copyIdInput = card.querySelector('input[name="copyId"]');
                let copyId = copyIdInput.value;
                if (copyId && !copyId.startsWith('new_')) {
                    const hiddenDelete = document.createElement('input');
                    hiddenDelete.type = 'hidden';
                    hiddenDelete.name = 'deleteCopyIds';
                    hiddenDelete.value = copyId;
                    document.getElementById('editBookForm').appendChild(hiddenDelete);
                }
                card.remove();
                if (container.children.length === 0 && noCopiesMsg) {
                    noCopiesMsg.style.display = 'block';
                }
            }
        }
    </script>
</body>
</html>