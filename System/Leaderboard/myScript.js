// Get game from URL parameter (default to maze)
const urlParams = new URLSearchParams(window.location.search);
const currentGame = urlParams.get('game') || 'maze';
const isMazeLeaderboard = currentGame === 'maze';

// Current user data
let currentUser = null;
let currentUserIdNumber = '';

// Fetch user session
async function fetchUserSession() {
    try {
        const response = await fetch('../Login/session_user.php', { credentials: 'include' });
        const data = await response.json();
        if (data.ok) {
            currentUser = data.username;
            currentUserIdNumber = data.user_id_number || '';
        }
    } catch (e) {
        console.log('Not logged in');
    }
}

// Fetch leaderboard data from API
async function fetchLeaderboard() {
    try {
        const response = await fetch(`leaderboard_api.php?action=get&game=${currentGame}`, { credentials: 'include' });
        const data = await response.json();
        if (data.ok && data.leaderboard) {
            return data.leaderboard;
        }
    } catch (e) {
        console.error('Failed to fetch leaderboard:', e);
    }
    return [];
}

// Render table with database data
async function renderTable(filter = "") {
    const tableBody = document.getElementById('tableBody');
    const timeHeader = document.getElementById('timeHeader');
    if (timeHeader) {
        timeHeader.innerText = isMazeLeaderboard ? 'TIME / BOOKS' : 'TIME';
    }
    tableBody.innerHTML = '<tr><td colspan="4">Loading...</td></tr>';
    
    const leaderboard = await fetchLeaderboard();
    tableBody.innerHTML = "";
    
    const filteredData = leaderboard.filter(row => 
        row.username.toLowerCase().includes(filter.toLowerCase())
    );
    
    filteredData.forEach((row, index) => {
        const timeDisplay = isMazeLeaderboard && row.level_reached !== null && row.level_reached !== undefined
            ? `${row.time_recorded} | ${row.level_reached} books`
            : row.time_recorded;
        const tr = document.createElement('tr');
        tr.innerHTML = `
            <td>${index + 1}</td>
            <td>${row.username}</td>
            <td>${row.display_id || row.user_id_number || row.user_id || ''}</td>
            <td>${timeDisplay}</td>
        `;
        tableBody.appendChild(tr);
    });
    
    if (filteredData.length === 0) {
        tableBody.innerHTML = '<tr><td colspan="4">No records yet. Play the game to set a time!</td></tr>';
    }
}

// Search functionality
const searchInput = document.getElementById('searchInput');
searchInput.onkeyup = () => {
    renderTable(searchInput.value);
};

// Initialize
fetchUserSession().then(() => {
    renderTable();
});
