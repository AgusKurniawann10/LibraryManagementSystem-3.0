function initTableSearch(tableId, searchInputId) {
    var table = document.getElementById(tableId);
    var searchInput = document.getElementById(searchInputId);
    
    if (!table || !searchInput) return;
    
    searchInput.addEventListener('keyup', function() {
        var searchText = this.value.toLowerCase();
        var rows = table.querySelectorAll('tbody tr');
        
        for (var i = 0; i < rows.length; i++) {
            var text = rows[i].textContent.toLowerCase();
            if (text.indexOf(searchText) !== -1) {
                rows[i].style.display = '';
            } else {
                rows[i].style.display = 'none';
            }
        }
    });
}

document.addEventListener('DOMContentLoaded', function() {
    initTableSearch('bookTable', 'bookSearch');
    initTableSearch('studentTable', 'studentSearch');
    initTableSearch('historyTable', 'historySearch');
});