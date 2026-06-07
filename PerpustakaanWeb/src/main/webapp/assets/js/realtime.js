var realtimeInterval = null;

function updateRealtimeClock() {
    var clockElement = document.getElementById('realtimeClock');
    var dateElement = document.getElementById('realtimeDate');
    
    if (clockElement) {
        var now = new Date();
        clockElement.textContent = now.toLocaleTimeString('id-ID');
    }
    
    if (dateElement) {
        var now = new Date();
        dateElement.textContent = now.toLocaleDateString('id-ID', {
            weekday: 'long',
            year: 'numeric',
            month: 'long',
            day: 'numeric'
        });
    }
}

function startRealtimeMonitoring() {
    updateRealtimeClock();
    if (realtimeInterval) clearInterval(realtimeInterval);
    realtimeInterval = setInterval(updateRealtimeClock, 1000);
}

document.addEventListener('DOMContentLoaded', startRealtimeMonitoring);
window.addEventListener('beforeunload', function() {
    if (realtimeInterval) clearInterval(realtimeInterval);
});