<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tambah Buku - Perpustakaan</title>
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
        .btn-back:hover { background: #5a6268; transform: translateY(-2px); }
        .form-container { background: white; border-radius: 10px; padding: 25px; box-shadow: 0 5px 15px rgba(0,0,0,0.08); }
        .form-section { margin-bottom: 30px; padding-bottom: 20px; border-bottom: 1px solid #eee; }
        .form-section h5 { margin-bottom: 20px; color: #2c3e50; font-weight: bold; }
        .copy-row { background: #f8f9fa; padding: 15px; border-radius: 8px; margin-bottom: 15px; border: 1px solid #dee2e6; }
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
            <div class="page-title"><i class="fas fa-plus-circle me-2"></i>Tambah Buku Baru</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="form-container">
            <c:if test="${not empty error}"><div class="alert alert-danger">${error}</div></c:if>
            
            <form id="bookForm" action="${pageContext.request.contextPath}/books/tambah" method="post" enctype="multipart/form-data">
                <!-- INFORMASI DASAR BUKU (sama seperti sebelumnya, tidak diubah) -->
                <div class="form-section">
                    <h5><i class="fas fa-info-circle me-2"></i>Informasi Dasar Buku</h5>
                    <div class="row">
                        <div class="col-md-6 mb-3"><label class="form-label">Judul Buku *</label><input type="text" name="title" class="form-control" required></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Penulis *</label><input type="text" name="author" class="form-control" required></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Co-Penulis</label><input type="text" name="coAuthor" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Seri</label><input type="text" name="seri" class="form-control"></div>                       
                        <div class="col-md-6 mb-3"><label class="form-label">No Panggil</label><input type="text" name="noPanggil" class="form-control"></div>                        
                        <div class="col-md-6 mb-3"><label class="form-label">Edisi</label><input type="text" name="edition" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">ISBN</label><input type="text" name="isbn" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Penerbit</label><input type="text" name="penerbit" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Tahun Terbit</label><input type="number" name="tahun" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Tipe Isi</label><input type="text" name="tipeIsi" class="form-control"></div> 
                        <div class="col-md-6 mb-3"><label class="form-label">Tipe Media</label><input type="text" name="tipeMedia" class="form-control"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Tipe Pembawa</label><input type="text" name="tipePembawa" class="form-control"></div>                        
                        <div class="col-md-6 mb-3"><label class="form-label">Subjek</label><input type="text" name="subjek" class="form-control"></div>                       
                        <div class="col-md-6 mb-3"><label class="form-label">Bahasa</label><input type="text" name="bahasa" class="form-control" value="Indonesia"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Tipe Buku</label>
                            <select name="tipe" class="form-select"><option value="Buku Teks">Buku Teks</option><option value="Novel">Novel</option><option value="Referensi">Referensi</option></select>
                        </div>
                        <div class="col-md-6 mb-3"><label class="form-label">Klasifikasi</label><input type="text" name="klasifikasi" class="form-control"></div>
                        <div class="col-md-12 mb-3"><label class="form-label">Deskripsi</label><textarea name="deskripsi" class="form-control" rows="3"></textarea></div>
                        <div class="col-md-12 mb-3"><label class="form-label">Info Detail Spesifik</label><textarea name="infoDetailSpesifik" class="form-control" rows="3"></textarea></div>
                        <div class="col-md-12 mb-3"><label class="form-label">Pernyataan</label><textarea name="pernyataan" class="form-control" rows="3"></textarea></div>
                        
                        <div class="col-md-6 mb-3"><label class="form-label">Type</label><input type="text" name="type" class="form-control" placeholder="Contoh: Text, Image, Digital"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Tanggung Jawab</label><input type="text" name="tanggungJawab" class="form-control" placeholder="Pihak yang bertanggung jawab"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Versi Lain</label><input type="text" name="versiLain" class="form-control" placeholder="Edisi lain, terjemahan, dll"></div>
                        <div class="col-md-6 mb-3"><label class="form-label">Lampiran Berkas</label><input type="file" name="lampiranBerkas" class="form-control"></div>
                        
                        <div class="col-md-12 mb-3"><label class="form-label">Cover Buku</label><input type="file" name="cover" class="form-control" accept="image/*"></div>
                    </div>
                </div>
                
                <!-- INFORMASI COPIES BUKU (hanya status Tersedia) -->
                <div class="form-section">
                    <h5><i class="fas fa-copy me-2"></i>Data Copies Buku</h5>
                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Prefix ID Copy</label>
                            <input type="text" id="prefixCopyId" name="prefixCopyId" class="form-control" value="C" placeholder="Contoh: C, CP, BK">
                            <small class="text-muted">ID akan digenerate otomatis: Prefix + Nomor Urut (C001, C002, dst)</small>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">Jumlah Copy *</label>
                            <input type="number" id="jumlahCopy" name="jumlahCopy" class="form-control" required min="1" value="1">
                        </div>
                        <div class="col-md-4 mb-3">
                            <label>&nbsp;</label>
                            <button type="button" class="btn btn-secondary form-control" onclick="generateCopyForms(true)">Generate Form Copy</button>
                        </div>
                    </div>
                    
                    <div id="copyFormsContainer"></div>
                </div>
                
                <div class="text-end">
                    <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Simpan Buku</button>
                    <button type="reset" class="btn btn-secondary"><i class="fas fa-undo"></i> Reset</button>
                </div>
            </form>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Array untuk menyimpan data copies sementara (tanpa ID copy)
        let copyDataArray = [];
        
        function saveCurrentCopyData() {
            const copyRows = document.querySelectorAll('.copy-row');
            copyDataArray = [];
            copyRows.forEach((row, idx) => {
                const locationInput = row.querySelector('input[name^="location_"]');
                const callNumberInput = row.querySelector('input[name^="callNumber_"]');
                const barcodeInput = row.querySelector('input[name^="barcode_"]');
                // status tidak perlu disimpan karena selalu Tersedia, tapi kita simpan untuk konsistensi
                copyDataArray.push({
                    location: locationInput ? locationInput.value : '',
                    callNumber: callNumberInput ? callNumberInput.value : '',
                    barcode: barcodeInput ? barcodeInput.value : '',
                    status: 'Tersedia'
                });
            });
            localStorage.setItem('tambahBuku_copyData', JSON.stringify(copyDataArray));
        }
        
        function loadStoredCopyData() {
            const stored = localStorage.getItem('tambahBuku_copyData');
            if (stored) {
                try {
                    copyDataArray = JSON.parse(stored);
                } catch(e) { copyDataArray = []; }
            } else {
                copyDataArray = [];
            }
        }
        
        function generateCopyForms(keepOldData = true) {
            const jumlah = parseInt(document.getElementById('jumlahCopy').value);
            let prefix = document.getElementById('prefixCopyId').value.trim();
            if (prefix === '') prefix = 'C';
            const container = document.getElementById('copyFormsContainer');
            
            if (isNaN(jumlah) || jumlah < 1) {
                alert('Masukkan jumlah copy yang valid (minimal 1)');
                return;
            }
            
            if (keepOldData) {
                saveCurrentCopyData();
            } else {
                copyDataArray = [];
                localStorage.removeItem('tambahBuku_copyData');
            }
            
            while (copyDataArray.length < jumlah) {
                copyDataArray.push({ location: '', callNumber: '', barcode: '', status: 'Tersedia' });
            }
            while (copyDataArray.length > jumlah) {
                copyDataArray.pop();
            }
            
            container.innerHTML = '';
            for (let i = 0; i < jumlah; i++) {
                const copyNumber = String(i + 1).padStart(3, '0');
                const generatedId = prefix + copyNumber;
                const existing = copyDataArray[i];
                
                const html = `
                    <div class="copy-row">
                        <h6><i class="fas fa-copy"></i> Copy #\${i + 1}</h6>
                        <div class="row">
                            <div class="col-md-3 mb-2">
                                <label class="form-label">ID Copy</label>
                                <input type="text" name="copyId_\${i}" class="form-control" value="\${generatedId}" readonly>
                            </div>
                            <div class="col-md-3 mb-2">
                                <label class="form-label">Lokasi</label>
                                <input type="text" name="location_\${i}" class="form-control" value="\${existing.location || ''}" placeholder="Contoh: My Library (895.63)">
                            </div>
                            <div class="col-md-3 mb-2">
                                <label class="form-label">Call Number</label>
                                <input type="text" name="callNumber_\${i}" class="form-control" value="\${existing.callNumber || ''}" placeholder="Contoh: 895.63 KAW f">
                            </div>
                            <div class="col-md-3 mb-2">
                                <label class="form-label">Barcode *</label>
                                <input type="text" name="barcode_\${i}" class="form-control" value="\${existing.barcode || ''}" required placeholder="Barcode unik">
                            </div>
                            <div class="col-md-3 mb-2">
                                <label class="form-label">Status</label>
                                <input type="text" class="form-control" value="Tersedia" readonly>
                                <input type="hidden" name="status_\${i}" value="Tersedia">
                            </div>
                        </div>
                    </div>
                `;
                container.insertAdjacentHTML('beforeend', html);
            }
            
            saveCurrentCopyData();
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            loadStoredCopyData();
            generateCopyForms(false);
            
            document.getElementById('bookForm').addEventListener('input', function(e) {
                if (e.target.closest('.copy-row')) {
                    saveCurrentCopyData();
                }
            });
            
            const jumlahInput = document.getElementById('jumlahCopy');
            const prefixInput = document.getElementById('prefixCopyId');
            if (jumlahInput) jumlahInput.addEventListener('change', function() { generateCopyForms(true); });
            if (prefixInput) prefixInput.addEventListener('input', function() { generateCopyForms(true); });
        });
        
        document.getElementById('bookForm').addEventListener('submit', function() {
            saveCurrentCopyData();
        });
    </script>
</body>
</html>