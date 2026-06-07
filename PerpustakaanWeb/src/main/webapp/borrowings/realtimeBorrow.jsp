<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Peminjaman Real-time - Perpustakaan</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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
        .stats-card { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; border-radius: 10px; padding: 20px; margin-bottom: 20px; }
        .stats-number { font-size: 2rem; font-weight: bold; }
        .countdown-timer { font-family: monospace; font-size: 1.2rem; font-weight: bold; }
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
            <div class="page-title"><i class="fas fa-chart-line me-2"></i>Peminjaman Real-time</div>
            <button class="btn-back" onclick="window.location.href='${pageContext.request.contextPath}/dashboard'"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</button>
        </div>
        
        <div class="row">
            <div class="col-md-3">
                <div class="stats-card text-center">
                    <i class="fas fa-chart-line fa-2x mb-2"></i>
                    <div class="stats-number" id="totalBorrowings">0</div>
                    <div>Total Peminjaman Hari Ini</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card text-center" style="background: linear-gradient(135deg, #f6d365 0%, #fda085 100%);">
                    <i class="fas fa-clock fa-2x mb-2"></i>
                    <div class="stats-number" id="activeBorrowings">0</div>
                    <div>Sedang Dipinjam</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card text-center" style="background: linear-gradient(135deg, #84fab0 0%, #8fd3f4 100%); color: #333;">
                    <i class="fas fa-check-circle fa-2x mb-2"></i>
                    <div class="stats-number" id="returnedToday">0</div>
                    <div>Dikembalikan Hari Ini</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stats-card text-center" style="background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 100%); color: #333;">
                    <i class="fas fa-exclamation-triangle fa-2x mb-2"></i>
                    <div class="stats-number" id="overdueCount">0</div>
                    <div>Terlambat</div>
                </div>
            </div>
        </div>
        
        <div class="row mt-4">
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <i class="fas fa-chart-bar"></i> Statistik Peminjaman per Bulan
                    </div>
                    <div class="card-body">
                        <canvas id="monthlyChart" height="200"></canvas>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card">
                    <div class="card-header bg-success text-white">
                        <i class="fas fa-book"></i> Buku Paling Populer
                    </div>
                    <div class="card-body">
                        <canvas id="popularBooksChart" height="200"></canvas>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="row mt-4">
            <div class="col-12">
                <div class="card">
                    <div class="card-header bg-warning text-dark">
                        <i class="fas fa-clock"></i> Peminjaman Aktif (Real-time)
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-bordered" id="activeTable">
                                <thead class="table-dark">
                                    <tr><th>Buku</th><th>Peminjam</th><th>Tanggal Pinjam</th><th>Jatuh Tempo</th><th>Sisa Waktu</th><th>Status</th></tr>
                                </thead>
                                <tbody id="activeBorrowingsBody">
                                    <tr><td colspan="6" class="text-center">Memuat data...</td></tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        var updateInterval;
        
        function fetchRealtimeData() {
            fetch('${pageContext.request.contextPath}/api/borrowings')
                .then(function(response) {
                    return response.json();
                })
                .then(function(data) {
                    // Update stats
                    document.getElementById('activeBorrowings').textContent = data.length;
                    document.getElementById('totalBorrowings').textContent = data.length;
                    
                    // Count overdue
                    var overdue = 0;
                    for (var i = 0; i < data.length; i++) {
                        if (new Date(data[i].dueDate) < new Date()) {
                            overdue++;
                        }
                    }
                    document.getElementById('overdueCount').textContent = overdue;
                    
                    // Build table rows
                    var tbody = document.getElementById('activeBorrowingsBody');
                    if (data.length === 0) {
                        tbody.innerHTML = '<tr><td colspan="6" class="text-center">Tidak ada peminjaman aktif</td></tr>';
                    } else {
                        var html = '';
                        for (var i = 0; i < data.length; i++) {
                            var borrowing = data[i];
                            var dueDate = new Date(borrowing.dueDate);
                            var now = new Date();
                            var diff = dueDate - now;
                            var daysLeft = Math.ceil(diff / (1000 * 60 * 60 * 24));
                            var isOverdue = diff < 0;
                            
                            var timeDisplay = '';
                            if (isOverdue) {
                                timeDisplay = '<span class="text-danger"><i class="fas fa-exclamation-triangle"></i> Terlambat ' + Math.abs(daysLeft) + ' hari</span>';
                            } else if (daysLeft <= 1) {
                                timeDisplay = '<span class="text-warning"><i class="fas fa-clock"></i> ' + daysLeft + ' hari lagi</span>';
                            } else {
                                timeDisplay = '<span>' + daysLeft + ' hari lagi</span>';
                            }
                            
                            var bookTitle = borrowing.bookTitle || '-';
                            var studentName = borrowing.studentName || borrowing.studentNis || '-';
                            var borrowDate = new Date(borrowing.borrowDate).toLocaleString('id-ID');
                            var dueDateStr = new Date(borrowing.dueDate).toLocaleString('id-ID');
                            var statusBadge = isOverdue ? 'bg-danger' : 'bg-warning';
                            var statusText = isOverdue ? 'Terlambat' : 'Dipinjam';
                            
                            html += '<tr>' +
                                        '<td>' + escapeHtml(bookTitle) + '</td>' +
                                        '<td>' + escapeHtml(studentName) + '</td>' +
                                        '<td>' + borrowDate + '</td>' +
                                        '<td>' + dueDateStr + '</td>' +
                                        '<td>' + timeDisplay + '</td>' +
                                        '<td><span class="badge ' + statusBadge + '">' + statusText + '</span></td>' +
                                    '</tr>';
                        }
                        tbody.innerHTML = html;
                    }
                })
                .catch(function(error) {
                    console.error('Error fetching realtime data:', error);
                });
        }
        
        function initCharts() {
            fetch('${pageContext.request.contextPath}/api/borrowings/history')
                .then(function(response) {
                    return response.json();
                })
                .then(function(history) {
                    // Monthly chart
                    var monthlyData = {};
                    for (var i = 0; i < history.length; i++) {
                        var h = history[i];
                        if (h.borrowDate) {
                            var date = new Date(h.borrowDate);
                            var monthYear = date.getFullYear() + '-' + (date.getMonth() + 1);
                            if (monthlyData[monthYear]) {
                                monthlyData[monthYear]++;
                            } else {
                                monthlyData[monthYear] = 1;
                            }
                        }
                    }
                    
                    var months = Object.keys(monthlyData).slice(-6);
                    var counts = [];
                    for (var i = 0; i < months.length; i++) {
                        counts.push(monthlyData[months[i]]);
                    }
                    
                    new Chart(document.getElementById('monthlyChart'), {
                        type: 'bar',
                        data: { 
                            labels: months, 
                            datasets: [{ 
                                label: 'Jumlah Peminjaman', 
                                data: counts, 
                                backgroundColor: '#667eea' 
                            }] 
                        },
                        options: { responsive: true, maintainAspectRatio: true }
                    });
                    
                    // Popular books chart
                    var bookCounts = {};
                    for (var i = 0; i < history.length; i++) {
                        var h = history[i];
                        if (h.bookTitle) {
                            if (bookCounts[h.bookTitle]) {
                                bookCounts[h.bookTitle]++;
                            } else {
                                bookCounts[h.bookTitle] = 1;
                            }
                        }
                    }
                    
                    var bookArray = [];
                    for (var title in bookCounts) {
                        bookArray.push({ title: title, count: bookCounts[title] });
                    }
                    bookArray.sort(function(a, b) { return b.count - a.count; });
                    var topBooks = bookArray.slice(0, 5);
                    
                    var topLabels = [];
                    var topData = [];
                    for (var i = 0; i < topBooks.length; i++) {
                        topLabels.push(topBooks[i].title);
                        topData.push(topBooks[i].count);
                    }
                    
                    new Chart(document.getElementById('popularBooksChart'), {
                        type: 'pie',
                        data: { 
                            labels: topLabels, 
                            datasets: [{ 
                                data: topData, 
                                backgroundColor: ['#667eea', '#764ba2', '#f6d365', '#84fab0', '#ff9a9e'] 
                            }] 
                        },
                        options: { responsive: true, maintainAspectRatio: true }
                    });
                })
                .catch(function(error) {
                    console.error('Error initializing charts:', error);
                });
        }
        
        function escapeHtml(text) {
            if (!text) return '';
            var div = document.createElement('div');
            div.textContent = text;
            return div.innerHTML;
        }
        
        fetchRealtimeData();
        initCharts();
        updateInterval = setInterval(fetchRealtimeData, 30000);
        
        window.addEventListener('beforeunload', function() {
            clearInterval(updateInterval);
        });
    </script>
</body>
</html>