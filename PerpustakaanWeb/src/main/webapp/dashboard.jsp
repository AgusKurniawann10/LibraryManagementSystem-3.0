<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Perpustakaan SMK Islam Insan Mulia</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f4f6f9;
        }
        
        .sidebar {
            position: fixed;
            left: 0;
            top: 0;
            height: 100%;
            width: 260px;
            background: linear-gradient(135deg, #1a252f 0%, #2c3e50 100%);
            color: white;
            z-index: 1000;
        }
        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }
        .sidebar-header h4 {
            margin: 0;
            font-size: 1.2rem;
        }
        .sidebar-header p {
            font-size: 0.8rem;
            opacity: 0.8;
            margin: 5px 0 0;
        }
        .sidebar-menu {
            padding: 20px 0;
        }
        .sidebar-menu .menu-item {
            padding: 12px 25px;
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            text-decoration: none;
            transition: all 0.3s;
        }
        .sidebar-menu .menu-item:hover {
            background: rgba(255,255,255,0.1);
            padding-left: 30px;
        }
        .sidebar-menu .menu-item i {
            width: 25px;
            font-size: 1.1rem;
        }
        /* Main content */
        .main-content {
            margin-left: 260px;
            padding: 20px;
            min-height: 100vh;
        }
        /* Top navbar */
        .top-navbar {
            background: white;
            padding: 15px 25px;
            border-radius: 10px;
            margin-bottom: 25px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .page-title {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
        }
        .user-welcome {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .user-name {
            font-weight: 500;
            color: #2c3e50;
        }
        .logout-btn {
            background: #dc3545;
            color: white;
            border: none;
            padding: 8px 18px;
            border-radius: 5px;
            cursor: pointer;
            transition: 0.3s;
            font-size: 0.85rem;
        }
        .logout-btn:hover { background: #c82333; transform: translateY(-2px); }
        /* Stats cards */
        .stats-card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            transition: transform 0.3s;
            border: 1px solid #eef2f6;
        }
        .stats-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .stats-icon {
            width: 65px;
            height: 65px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin-bottom: 15px;
        }
        .stats-number {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 5px;
            color: #1e293b;
        }
        .stats-label {
            color: #64748b;
            font-size: 0.9rem;
            font-weight: 500;
        }
        .bg-primary-gradient { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); color: white; }
        .bg-success-gradient { background: linear-gradient(135deg, #11998e 0%, #38ef7d 100%); color: white; }
        .bg-warning-gradient { background: linear-gradient(135deg, #f6d365 0%, #fda085 100%); color: white; }
        /* Chart & Recent Activity */
        .card-modern {
            background: white;
            border-radius: 10px;
            border: none;
            box-shadow: 0 2px 5px rgba(0,0,0,0.05);
            margin-bottom: 25px;
            overflow: hidden;
        }
        .card-header-modern {
            background: white;
            border-bottom: 1px solid #eef2f6;
            padding: 15px 20px;
            font-weight: 600;
            color: #2c3e50;
        }
        .activity-item {
            padding: 12px 20px;
            border-bottom: 1px solid #f0f0f0;
            transition: 0.2s;
        }
        .activity-item:hover { background: #fafbfc; }
        .activity-icon {
            width: 35px;
            height: 35px;
            border-radius: 10px;
            background: #eef2ff;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            margin-right: 12px;
        }
        @media (max-width: 768px) {
            .sidebar { left: -260px; }
            .main-content { margin-left: 0; }
        }
    </style>
</head>
<body>
    <!-- Sidebar -->
    <div class="sidebar">
        <div class="sidebar-header">
            <h4>📚 Perpustakaan</h4>
            <p>SMK Islam Insan Mulia</p>
        </div>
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

    <!-- Main Content -->
    <div class="main-content">
        <div class="top-navbar">
            <div class="page-title"><i class="fas fa-tachometer-alt me-2"></i> Dashboard</div>
            <div class="user-welcome">
                <span class="user-name"><i class="fas fa-user-circle me-1"></i> ${sessionScope.user.namaLengkap}</span>
                <button class="logout-btn" onclick="if(confirm('Yakin ingin logout?')) window.location.href='${pageContext.request.contextPath}/logout'"><i class="fas fa-sign-out-alt"></i> Logout</button>
            </div>
        </div>

        <!-- Stats Cards -->
        <div class="row">
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon bg-primary-gradient"><i class="fas fa-book"></i></div>
                    <div class="stats-number">${totalBooks}</div>
                    <div class="stats-label">Total Koleksi Buku</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon bg-success-gradient"><i class="fas fa-users"></i></div>
                    <div class="stats-number">${totalStudents}</div>
                    <div class="stats-label">Total Anggota Aktif</div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="stats-card">
                    <div class="stats-icon bg-warning-gradient"><i class="fas fa-book-reader"></i></div>
                    <div class="stats-number">${activeBorrowings}</div>
                    <div class="stats-label">Peminjaman Berlangsung</div>
                </div>
            </div>
        </div>

        <!-- Charts & Recent Activities -->
        <div class="row">
            <!-- Chart: Peminjaman Bulanan -->
            <div class="col-lg-6">
                <div class="card-modern">
                    <div class="card-header-modern">
                        <i class="fas fa-chart-line me-2"></i> Statistik Peminjaman (6 Bulan Terakhir)
                    </div>
                    <div class="p-3">
                        <canvas id="borrowChart" height="220"></canvas>
                        <div id="chartError" class="alert alert-warning mt-2 d-none">Gagal memuat data statistik</div>
                    </div>
                </div>
            </div>
            <!-- Aktivitas Terbaru -->
            <div class="col-lg-6">
                <div class="card-modern">
                    <div class="card-header-modern">
                        <i class="fas fa-clock me-2"></i> Aktivitas Terbaru
                    </div>
                    <div id="recentActivityList" class="p-0">
                        <div class="text-center py-4 text-muted">Memuat aktivitas terbaru...</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Info Sistem & Realtime -->
        <div class="card-modern">
            <div class="card-header-modern">
                <i class="fas fa-info-circle me-2"></i> Informasi Sistem
            </div>
            <div class="p-4">
                <div class="row">
                    <div class="col-md-6">
                        <p><strong><i class="fas fa-school me-2"></i> Sekolah:</strong> SMK Islam Insan Mulia</p>
                        <p><strong><i class="fas fa-code-branch me-2"></i> Versi Aplikasi:</strong> 2.0 (Enhanced)</p>
                    </div>
                    <div class="col-md-6">
                        <p><strong><i class="fas fa-database me-2"></i> Status Database:</strong> <span class="badge bg-success">Online</span></p>
                        <p><strong><i class="fas fa-calendar-alt me-2"></i> Waktu Real Time:</strong> <span id="realtime"></span></p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Realtime clock
        function updateTime() {
            document.getElementById('realtime').innerHTML = new Date().toLocaleString('id-ID');
        }
        updateTime();
        setInterval(updateTime, 1000);

        // Fungsi untuk memuat data statistik peminjaman per bulan (6 bulan terakhir)
        async function loadMonthlyStats() {
            try {
                const response = await fetch('${pageContext.request.contextPath}/api/statistics/borrowings-per-month');
                if (!response.ok) throw new Error('Gagal mengambil data statistik');
                const data = await response.json();
                return data;
            } catch (error) {
                console.error('Error statistik:', error);
                return null;
            }
        }

        async function initChart() {
            const canvas = document.getElementById('borrowChart');
            const ctx = canvas.getContext('2d');
            const stats = await loadMonthlyStats();
            let labels = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun'];
            let values = [0, 0, 0, 0, 0, 0];
            let showError = false;

            if (stats && stats.labels && stats.data) {
                labels = stats.labels.map(label => {
                    const [year, month] = label.split('-');
                    const monthNames = ['Jan', 'Feb', 'Mar', 'Apr', 'Mei', 'Jun', 'Jul', 'Agu', 'Sep', 'Okt', 'Nov', 'Des'];
                    return `${monthNames[parseInt(month)-1]} ${year}`;
                });
                values = stats.data;
            } else {
                showError = true;
                document.getElementById('chartError').classList.remove('d-none');
            }

            if (window.borrowChartInstance) {
                window.borrowChartInstance.destroy();
            }

            window.borrowChartInstance = new Chart(ctx, {
                type: 'line',
                data: {
                    labels: labels,
                    datasets: [{
                        label: 'Jumlah Peminjaman',
                        data: values,
                        borderColor: '#667eea',
                        backgroundColor: 'rgba(102, 126, 234, 0.1)',
                        borderWidth: 2,
                        tension: 0.3,
                        fill: true,
                        pointBackgroundColor: '#667eea',
                        pointRadius: 4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: { legend: { position: 'top' } }
                }
            });
        }

        async function loadRecentActivity() {
            const container = document.getElementById('recentActivityList');
            try {
                const response = await fetch('${pageContext.request.contextPath}/api/borrowings');
                const data = await response.json();
                if (data.length === 0) {
                    container.innerHTML = '<div class="text-center py-4 text-muted">Belum ada aktivitas peminjaman</div>';
                    return;
                }
                const recent = data.slice(0, 5);
                let html = '';
                for (let b of recent) {
                    let statusClass = b.status === 'Dipinjam' ? 'warning' : 'success';
                    let icon = b.status === 'Dipinjam' ? 'hand-holding-heart' : 'check-circle';
                    let date = new Date(b.borrowDate).toLocaleDateString('id-ID');
                    html += `
                        <div class="activity-item d-flex align-items-center">
                            <div class="activity-icon">
                                <i class="fas fa-\${icon} text-primary"></i>
                            </div>
                            <div class="flex-grow-1">
                                <strong>\${escapeHtml(b.bookTitle || '-')}</strong><br>
                                <small class="text-muted">Dipinjam oleh \${escapeHtml(b.studentName || b.studentNis || '-')} - ${date}</small>
                            </div>
                            <span class="badge bg-\${statusClass}">\${b.status}</span>
                        </div>
                    `;
                }
                container.innerHTML = html;
            } catch (error) {
                console.error('Error loading activity:', error);
                container.innerHTML = '<div class="text-center py-4 text-danger">Gagal memuat aktivitas terbaru</div>';
            }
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

        document.addEventListener('DOMContentLoaded', function() {
            initChart();
            loadRecentActivity();
        });
    </script>
</body>
</html>