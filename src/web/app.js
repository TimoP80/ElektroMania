// Test function to verify JavaScript is loading
window.testFunction = function() {
    console.log('JavaScript is loading correctly');
};

// Loading Screen Controller
class LoadingScreen {
    constructor() {
        this.stages = [
            { id: 'stage1', name: 'Loading Assets', text: 'Loading game assets and resources...' },
            { id: 'stage2', name: 'Initializing Audio', text: 'Setting up audio system...' },
            { id: 'stage3', name: 'Setting Up Game World', text: 'Initializing game world simulation...' },
            { id: 'stage4', name: 'Generating Artists', text: 'Creating artist database...' },
            { id: 'stage5', name: 'Creating Record Labels', text: 'Building record label data...' },
            { id: 'stage6', name: 'Configuring Radio Stations', text: 'Setting up radio stations...' }
        ];
        this.currentStage = 0;
        this.startTime = null;
        this.progressElement = document.getElementById('loadingProgress');
        this.percentageElement = document.getElementById('loadingPercentage');
        this.statusElement = document.getElementById('loadingStatusText');
        this.etaElement = document.getElementById('loadingETA');
    }

    show() {
        const screen = document.getElementById('loadingScreen');
        if (screen) {
            screen.classList.remove('hidden');
        }
        this.startTime = Date.now();
        this.resetStages();
    }

    hide() {
        const screen = document.getElementById('loadingScreen');
        if (screen) {
            screen.classList.add('hidden');
        }
    }

    resetStages() {
        this.stages.forEach((stage, index) => {
            const el = document.getElementById(stage.id);
            if (el) {
                el.classList.remove('active', 'completed');
            }
        });
    }

    updateProgress(percentage, stageIndex = null, customText = null) {
        // Update progress bar
        if (this.progressElement) {
            this.progressElement.style.width = percentage + '%';
        }
        
        // Update percentage text
        if (this.percentageElement) {
            this.percentageElement.textContent = Math.floor(percentage) + '%';
        }

        // Update stage indicators
        if (stageIndex !== null && stageIndex >= 0 && stageIndex < this.stages.length) {
            // Mark previous stages as completed
            for (let i = 0; i < stageIndex; i++) {
                const el = document.getElementById(this.stages[i].id);
                if (el) {
                    el.classList.add('completed');
                    el.classList.remove('active');
                }
            }

            // Mark current stage as active
            const currentEl = document.getElementById(this.stages[stageIndex]);
            if (currentEl) {
                currentEl.classList.add('active');
                currentEl.classList.remove('completed');
            }
        }

        // Update status text
        if (this.statusElement) {
            if (customText) {
                this.statusElement.textContent = customText;
            } else if (stageIndex >= 0 && stageIndex < this.stages.length) {
                this.statusElement.textContent = this.stages[stageIndex].text;
            }
        }

        // Calculate and update ETA
        if (this.startTime && percentage > 0) {
            const elapsed = Date.now() - this.startTime;
            const estimatedTotal = (elapsed / percentage) * 100;
            const remaining = Math.max(0, estimatedTotal - elapsed);
            
            if (this.etaElement) {
                const seconds = Math.ceil(remaining / 1000);
                if (seconds < 60) {
                    this.etaElement.textContent = `Estimated time: ${seconds}s remaining`;
                } else {
                    const mins = Math.floor(seconds / 60);
                    const secs = seconds % 60;
                    this.etaElement.textContent = `Estimated time: ${mins}m ${secs}s remaining`;
                }
            }
        }
    }
}

// Global loading screen instance
window.loadingScreen = new LoadingScreen();

class ElektroManiaUI {
    constructor() {
        console.log('Initializing ElektroManiaUI...');
        
        // Check if io is available
        if (typeof io !== 'function') {
            console.error('socket.io client not loaded! io is:', typeof io);
            // Fallback: try to load socket.io dynamically
            this.loadSocketIO().then(() => {
                this.initializeSocket();
            }).catch(err => {
                console.error('Failed to load socket.io:', err);
            });
        } else {
            this.initializeSocket();
        }
        
        this.gameData = null;
        this.modalOpen = false;
    }
    
    async loadSocketIO() {
        return new Promise((resolve, reject) => {
            const script = document.createElement('script');
            script.src = '/socket.io/socket.io.js';
            script.onload = () => {
                console.log('socket.io loaded dynamically');
                resolve();
            };
            script.onerror = (err) => {
                console.error('Failed to load socket.io script:', err);
                reject(err);
            };
            document.head.appendChild(script);
        });
    }
    
    initializeSocket() {
        console.log('Creating socket connection...');
        try {
            this.socket = io();
            
            if (!this.socket) {
                throw new Error('Failed to create socket connection');
            }
            
            console.log('Socket created, setting up listeners...');
            this.setupSocketListeners();
            this.setupEventListeners();
            console.log('ElektroManiaUI initialized successfully');
        } catch (err) {
            console.error('Error creating socket:', err);
            this.showNotification('Failed to connect to game server. Please refresh the page.', 'error');
        }
    }

    setupSocketListeners() {
        // Connection status
        this.socket.on('connect', () => {
            this.updateConnectionStatus(true);
            console.log('Connected to game server');
        });

        this.socket.on('connect_error', (err) => {
            console.error('Socket connection error:', err.message);
            this.updateConnectionStatus(false);
        });

        this.socket.on('connect_timeout', (err) => {
            console.error('Socket connection timeout:', err);
        });

        this.socket.on('error', (err) => {
            console.error('Socket error:', err);
        });

        this.socket.on('disconnect', () => {
            this.updateConnectionStatus(false);
            console.log('Disconnected from game server');
        });

        // Game data updates
        this.socket.on('gameData', (data) => {
            console.log('Received gameData - player:', data.player, 'labels:', data.recordLabels?.length);
            this.gameData = data;
            this.updateUI();
        });

        // Game events
        this.socket.on('worldEvent', (event) => {
            this.addEventToLog(event);
        });

        this.socket.on('releaseCreated', (release) => {
            this.showNotification(`Release "${release.title}" created successfully!`, 'success');
        });

        this.socket.on('artistSigned', (data) => {
            if (data.success) {
                this.showNotification('Artist signed successfully!', 'success');
            } else {
                this.showNotification('Failed to sign artist', 'error');
            }
        });

        this.socket.on('artistTrained', (data) => {
            this.showNotification(`Artist trained successfully!`, 'success');
        });

        this.socket.on('equipmentPurchased', (data) => {
            this.showNotification(`Equipment "${data.equipment.name}" purchased successfully!`, 'success');
        });

        this.socket.on('contractSigned', (data) => {
            this.showNotification(`Contract signed with ${data.artist.name}!`, 'success');
        });

        this.socket.on('releasePromoted', (data) => {
            this.showNotification(`Release promoted on ${data.radioStation.name}!`, 'success');
        });

        this.socket.on('achievementUnlocked', (achievement) => {
            this.showNotification(`🏆 Achievement Unlocked: ${achievement.name}!`, 'success');
        });

        this.socket.on('gameSaved', (data) => {
            this.showNotification(`Game saved successfully!`, 'success');
        });

        this.socket.on('gameLoaded', (data) => {
            this.showNotification(`Game loaded successfully!`, 'success');
            // Hide start screen and show game interface
            document.getElementById('startScreen').style.display = 'none';
            document.getElementById('gameInterface').style.display = 'block';
            // Hide loading screen
            if (window.loadingScreen) {
                window.loadingScreen.hide();
            }
        });

        this.socket.on('saveGamesList', (saveGames) => {
            this.displaySaveGames(saveGames);
        });

        this.socket.on('error', (error) => {
            this.showNotification(error.message, 'error');
        });
    }

    setupEventListeners() {
        // Modal close buttons
        document.addEventListener('click', (e) => {
            if (e.target.classList.contains('modal')) {
                this.modalOpen = false;
                this.closeModal(e.target.id);
            }
        });

        // Keyboard shortcuts
        document.addEventListener('keydown', (e) => {
            if (e.key === 'Escape' && this.modalOpen) {
                this.modalOpen = false;
            }
        });
    }

    updateConnectionStatus(connected) {
        const statusElement = document.getElementById('connectionStatus');
        if (statusElement) {
            statusElement.textContent = connected ? '🟢 Connected' : '🔴 Disconnected';
            statusElement.style.color = connected ? '#2ecc71' : '#e74c3c';
        }
    }

    updateStats() {
        console.log('updateStats called - gameData:', this.gameData ? 'exists' : 'null');
        
        // Update player stats
        const player = this.gameData?.player;
        const playerLabel = this.gameData?.recordLabels?.find(label => label.id === player?.labelId);
        
        console.log('Player:', player);
        console.log('Player label:', playerLabel);
        
        // Update total artists count
        const totalArtists = (this.gameData?.artists || []).length;
        const totalArtistsEl = document.getElementById('totalArtists');
        if (totalArtistsEl) {
            totalArtistsEl.textContent = totalArtists;
            console.log('totalArtists set to:', totalArtists);
        }
        
        // Update total releases count
        const totalReleases = (this.gameData?.releases || []).length;
        const totalReleasesEl = document.getElementById('totalReleases');
        if (totalReleasesEl) {
            totalReleasesEl.textContent = totalReleases;
            console.log('totalReleases set to:', totalReleases);
        }
        
        // Update total labels count
        const totalLabels = (this.gameData?.recordLabels || []).length;
        const totalLabelsEl = document.getElementById('totalLabels');
        if (totalLabelsEl) {
            totalLabelsEl.textContent = totalLabels;
            console.log('totalLabels set to:', totalLabels);
        }
        
        // Update player money
        const playerMoneyEl = document.getElementById('playerMoney');
        if (playerMoneyEl && player) {
            playerMoneyEl.textContent = '$' + player.money.toLocaleString();
            console.log('playerMoney set to:', player.money);
        }
        
        // Update label reputation
        const labelReputationEl = document.getElementById('labelReputation');
        if (labelReputationEl && playerLabel) {
            labelReputationEl.textContent = playerLabel.reputation;
            console.log('labelReputation set to:', playerLabel.reputation);
        }
        
        // Update game date
        const gameDateEl = document.getElementById('gameDate');
        if (gameDateEl) {
            const day = this.gameData.gameDate ? Math.floor((new Date(this.gameData.gameDate) - new Date(this.gameData.startDate)) / (1000 * 60 * 60 * 24)) + 1 : 1;
            gameDateEl.textContent = 'Day ' + day;
        }
    }

    updateUI() {
        if (!this.gameData) {
            console.log('updateUI called but no gameData');
            return;
        }

        console.log('updateUI called with gameData');
        this.updateArtistsList();
        this.updateReleasesList();
        this.updateLabelsList();
        this.updateEquipmentList();
        this.updateRadioList();
        this.updateChartsList();
        this.updateStats();
        this.updateEventsLog();
        this.updateExpensesList();
        this.updateAchievementsList();

        // Update modals
        this.updateModalOptions();
    }

    updateArtistsList() {
        const container = document.getElementById('artistsList');
        if (!container) return;
        
        const artists = this.gameData?.artists || [];
        
        container.innerHTML = artists.map(artist => {
            const label = this.gameData.recordLabels.find(l => l.id === artist.labelId);
            return `
                <div class="artist-card">
                    <strong>${artist.name}</strong> ${artist.type === 'band' ? '(Band)' : '(Solo)'}<br>
                    <small>Genre: ${artist.genre} | Popularity: ${artist.popularity} | Skill: ${artist.skill}</small><br>
                    <small>Country: ${artist.country} | Happiness: ${artist.happiness} | Energy: ${artist.energy}</small><br>
                    ${label ? `<small>Label: ${label.name}</small>` : '<small>Status: Unsigned</small>'}
                </div>
            `;
        }).join('');
    }

    updateReleasesList() {
        const container = document.getElementById('releasesList');
        if (!container) return;
        
        const releases = this.gameData?.releases || [];
        
        container.innerHTML = releases.map(release => {
            const artist = this.gameData.artists.find(a => a.id === release.artistId);
            return `
                <div class="release-card">
                    <strong>${release.title}</strong> by ${artist?.name || 'Unknown'}<br>
                    <small>Genre: ${release.genre} | Release Date: ${new Date(release.releaseDate).toLocaleDateString()}</small><br>
                    <small>Sales: ${release.sales || 0} | Chart Position: ${release.chartPosition || 'N/A'}</small>
                </div>
            `;
        }).join('');
    }

    updateLabelsList() {
        const container = document.getElementById('labelsList');
        if (!container) return;
        
        const labels = this.gameData?.recordLabels || [];
        
        container.innerHTML = labels.map(label => {
            return `
                <div class="label-card ${!label.is_ai ? 'player-label' : ''}">
                    <strong>${label.name}</strong> ${label.is_ai ? '(AI)' : '(Player)'}<br>
                    <small>Country: ${label.country} | Money: $${label.money.toLocaleString()}</small><br>
                    <small>Reputation: ${label.reputation} | Artists: ${label.artists.length}</small><br>
                </div>
            `;
        }).join('');
    }

    updateEquipmentList() {
        const container = document.getElementById('equipmentList');
        if (!container) return;
        
        const equipment = this.gameData?.equipment || [];
        
        container.innerHTML = equipment.filter(e => e.owned).map(item => `
            <div class="equipment-card">
                <strong>${item.name}</strong><br>
                <small>${item.category} | Quality: ${item.quality}</small>
            </div>
        `).join('') || '<p>No equipment owned</p>';
    }

    updateRadioList() {
        const container = document.getElementById('radioList');
        if (!container) return;
        
        const stations = this.gameData?.radio_stations || [];
        
        container.innerHTML = stations.map(station => `
            <div class="radio-card">
                <strong>${station.name}</strong><br>
                <small>Genre: ${station.genre} | Listeners: ${station.listeners}</small><br>
                <small>Cost per play: $${station.cost_per_play}</small>
            </div>
        `).join('');
    }

    updateChartsList() {
        const container = document.getElementById('chartsList');
        if (!container) return;
        
        const charts = this.gameData?.charts || [];
        
        container.innerHTML = charts.map(chart => `
            <div class="chart-card">
                <strong>${chart.name}</strong> (${chart.genre})<br>
                <small>Entries: ${chart.entries?.length || 0}</small>
            </div>
        `).join('');
    }

    updateExpensesList() {
        const container = document.getElementById('expensesList');
        if (!container) return;
        
        const expenses = this.gameData?.expenses || [];
        
        container.innerHTML = expenses.slice(-10).reverse().map(expense => `
            <div class="expense-item">
                <small>${new Date(expense.date).toLocaleDateString()} - ${expense.description}: $${expense.amount}</small>
            </div>
        `).join('') || '<p>No expenses yet</p>';
    }

    updateAchievementsList() {
        const container = document.getElementById('achievementsList');
        if (!container) return;
        
        const achievements = this.gameData?.achievements || [];
        
        container.innerHTML = achievements.map(achievement => `
            <div class="achievement-item">
                <strong>🏆 ${achievement.name}</strong><br>
                <small>${achievement.description}</small>
            </div>
        `).join('') || '<p>No achievements yet</p>';
    }

    updateEventsLog() {
        const container = document.getElementById('eventsLog');
        if (!container) return;
        
        const events = this.gameData?.events || [];
        
        container.innerHTML = events.slice(-20).reverse().map(event => `
            <div class="event-item">
                <small>${new Date(event.date).toLocaleString()} - ${event.message}</small>
            </div>
        `).join('') || '<p>No events yet</p>';
        
        // Keep only last 20 events
        while (container.children.length > 20) {
            container.removeChild(container.lastChild);
        }
    }

    closeModal(modalId) {
        const modal = document.getElementById(modalId);
        if (modal) {
            modal.style.display = 'none';
        }
    }

    updateModalOptions() {
        if (!this.gameData) return;
        
        // Update artist select options
        const releaseArtistSelect = document.getElementById('releaseArtist');
        const artists = this.gameData.artists || [];
        
        releaseArtistSelect.innerHTML = '<option value="">Select an artist</option>' +
            artists.map(artist => 
                `<option value="${artist.id}">${artist.name} (${artist.genre})</option>`
            ).join('');

        // Update signed artists for training and contracts
        const signedArtists = artists.filter(artist => artist.labelId);
        const artistToSignSelect = document.getElementById('artistToSign');
        const artistToTrainSelect = document.getElementById('artistToTrain');
        const contractArtistSelect = document.getElementById('contractArtist');

        // For signing artists - show only unsigned artists
        const unsignedArtists = artists.filter(artist => !artist.labelId);
        
        artistToSignSelect.innerHTML = '<option value="">Select an artist</option>' +
            unsignedArtists.map(artist => 
                `<option value="${artist.id}">${artist.name}</option>`
            ).join('');

        // For training artists - show only signed artists
        artistToTrainSelect.innerHTML = '<option value="">Select an artist</option>' +
            signedArtists.map(artist => 
                `<option value="${artist.id}">${artist.name}</option>`
            ).join('');

        // For contract negotiation - show only unsigned artists
        contractArtistSelect.innerHTML = '<option value="">Select an artist</option>' +
            unsignedArtists.map(artist => 
                `<option value="${artist.id}">${artist.name}</option>`
            ).join('');

        // Update equipment select options
        const equipmentToBuySelect = document.getElementById('equipmentToBuy');
        const equipment = this.gameData.equipment || [];
        const availableEquipment = equipment.filter(item => !item.owned);
        
        equipmentToBuySelect.innerHTML = '<option value="">Select equipment</option>' +
            availableEquipment.map(item => 
                `<option value="${item.id}">${item.name} - $${item.price}</option>`
            ).join('');

        // Update release promotion options
        const releaseToPromoteSelect = document.getElementById('releaseToPromote');
        const releases = this.gameData.releases || [];
        const playerReleases = releases.filter(release => release.labelId === this.gameData.player.labelId);
        
        releaseToPromoteSelect.innerHTML = '<option value="">Select a release</option>' +
            playerReleases.map(release => {
                const artist = this.gameData.artists.find(a => a.id === release.artistId);
                return `<option value="${release.id}">${release.title} - ${artist?.name || 'Unknown'}</option>`;
            }).join('');

        // Update radio station options
        const radioStationSelect = document.getElementById('radioStation');
        const radioStations = this.gameData.radio_stations || [];
        
        radioStationSelect.innerHTML = '<option value="">Select a radio station</option>' +
            radioStations.map(station => 
                `<option value="${station.id}">${station.name} - $${station.cost_per_play}/play</option>`
            ).join('');
    }

    showNotification(message, type = 'info') {
        const notification = document.createElement('div');
        notification.className = `notification notification-${type}`;
        notification.textContent = message;
        notification.style.cssText = `
            position: fixed;
            top: 20px;
            left: 50%;
            transform: translateX(-50%);
            padding: 15px 25px;
            border-radius: 25px;
            color: white;
            font-weight: bold;
            z-index: 10000;
            opacity: 0;
            transition: opacity 0.3s ease;
        `;

        switch(type) {
            case 'success':
                notification.style.background = 'linear-gradient(45deg, #2ecc71, #27ae60)';
                break;
            case 'error':
                notification.style.background = 'linear-gradient(45deg, #e74c3c, #c0392b)';
                break;
            default:
                notification.style.background = 'linear-gradient(45deg, #3498db, #2980b9)';
        }

        document.body.appendChild(notification);
        
        setTimeout(() => {
            notification.style.opacity = '1';
        }, 100);

        setTimeout(() => {
            notification.style.opacity = '0';
            setTimeout(() => {
                document.body.removeChild(notification);
            }, 300);
        }, 3000);
    }

    loadSaveGames() {
        console.log('loadSaveGames called');
        const container = document.getElementById('saveGamesList');
        if (container) {
            container.innerHTML = '<p>Loading save games...</p>';
        }
        
        if (this.socket) {
            this.socket.emit('getSaveGames');
        }
    }

    displaySaveGames(saveGames) {
        const container = document.getElementById('saveGamesList');
        if (!container) return;
        
        if (!saveGames || saveGames.length === 0) {
            container.innerHTML = '<p>No save games found</p>';
            return;
        }
        
        container.innerHTML = saveGames.map(save => `
            <div class="save-game-item" onclick="loadSpecificGame('${save.id}')">
                <strong>${save.name}</strong><br>
                <small>Date: ${new Date(save.date).toLocaleString()}</small><br>
                <small>Game Date: ${save.gameData && save.gameData.gameDate ? new Date(save.gameData.gameDate).toLocaleDateString() : 'N/A'}</small><br>
                <small>Money: ${save.gameData && save.gameData.player ? save.gameData.player.money.toLocaleString() : 0}</small>
            </div>
        `).join('');
    }

    addEventToLog(event) {
        const container = document.getElementById('eventsLog');
        if (!container) return;
        
        const eventDiv = document.createElement('div');
        eventDiv.className = 'event-item';
        eventDiv.innerHTML = `<small>${new Date(event.date).toLocaleString()} - ${event.message}</small>`;
        
        container.insertBefore(eventDiv, container.firstChild);
        
        // Keep only last 20 events
        while (container.children.length > 20) {
            container.removeChild(container.lastChild);
        }
    }
}

// Global UI instance - initialized on page load
let ui;

// Tab switching function
function switchTab(tabName) {
    // Map tab names to content IDs (tab name -> content ID with -tab suffix)
    const tabContentMap = {
        'artists': 'artists-tab',
        'releases': 'releases-tab',
        'labels': 'labels-tab',
        'equipment': 'equipment-tab',
        'radio': 'radio-tab',
        'charts': 'charts-tab'
    };
    
    const contentId = tabContentMap[tabName];
    if (!contentId) {
        console.error('Unknown tab:', tabName);
        return;
    }
    
    // Hide all tab contents
    const tabContents = document.querySelectorAll('.tab-content');
    tabContents.forEach(content => {
        content.classList.remove('active');
    });
    
    // Deactivate all tab buttons
    const tabButtons = document.querySelectorAll('.tab');
    tabButtons.forEach(button => {
        button.classList.remove('active');
    });
    
    // Show selected tab content
    const selectedContent = document.getElementById(contentId);
    if (selectedContent) {
        selectedContent.classList.add('active');
    }
    
    // Activate selected tab button by finding the button with matching onclick
    const selectedButton = document.querySelector(`.tab[onclick*="${tabName}"]`);
    if (selectedButton) {
        selectedButton.classList.add('active');
    }
}

// Modal functions
function showCreateReleaseModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('createReleaseModal').style.display = 'block';
}

function showSignArtistModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('signArtistModal').style.display = 'block';
}

function showTrainArtistModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('trainArtistModal').style.display = 'block';
}

function showPurchaseEquipmentModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('purchaseEquipmentModal').style.display = 'block';
}

function showNegotiateContractModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('negotiateContractModal').style.display = 'block';
}

function showPromoteReleaseModal() {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = true;
    document.getElementById('promoteReleaseModal').style.display = 'block';
}

function closeModal(modalId) {
    if (!ui) ui = new ElektroManiaUI();
    ui.modalOpen = false;
    document.getElementById(modalId).style.display = 'none';
    // Update modal options after closing to refresh the data
    setTimeout(() => ui.updateModalOptions(), 100);
}

function createRelease() {
    const title = document.getElementById('releaseTitle').value;
    const artistId = document.getElementById('releaseArtist').value;
    const genre = document.getElementById('releaseGenre').value;

    if (!title || !artistId || !genre) {
        ui.showNotification('Please fill all fields', 'error');
        return;
    }

    ui.socket.emit('createRelease', { title, artistId, genre });
    closeModal('createReleaseModal');
    
    // Clear form
    document.getElementById('releaseTitle').value = '';
    document.getElementById('releaseArtist').value = '';
    document.getElementById('releaseGenre').value = '';
}

function signArtist() {
    const artistId = document.getElementById('artistToSign').value;

    if (!artistId) {
        ui.showNotification('Please select an artist', 'error');
        return;
    }

    ui.socket.emit('signArtist', { artistId });
    closeModal('signArtistModal');
    
    // Clear form
    document.getElementById('artistToSign').value = '';
}

function trainArtist() {
    const artistId = document.getElementById('artistToTrain').value;
    const trainingType = document.getElementById('trainingType').value;

    if (!artistId) {
        ui.showNotification('Please select an artist', 'error');
        return;
    }

    ui.socket.emit('trainArtist', { artistId, training_type: trainingType });
    closeModal('trainArtistModal');
    
    // Clear form
    document.getElementById('artistToTrain').value = '';
    document.getElementById('trainingType').value = '';
}

function purchaseEquipment() {
    const equipmentId = document.getElementById('equipmentToBuy').value;

    if (!equipmentId) {
        ui.showNotification('Please select equipment', 'error');
        return;
    }

    ui.socket.emit('purchaseEquipment', { equipmentId });
    closeModal('purchaseEquipmentModal');
    
    // Clear form
    document.getElementById('equipmentToBuy').value = '';
}

function negotiateContract() {
    const artistId = document.getElementById('contractArtist').value;
    const contractType = document.getElementById('contractType').value;
    const percentage = document.getElementById('contractPercentage').value;

    if (!artistId || !contractType) {
        ui.showNotification('Please fill all fields', 'error');
        return;
    }

    ui.socket.emit('signContract', { artistId, contract_type: contractType, percentage: parseInt(percentage) });
    closeModal('negotiateContractModal');
    
    // Clear form
    document.getElementById('contractArtist').value = '';
    document.getElementById('contractType').value = '';
    document.getElementById('contractPercentage').value = '';
}

function promoteRelease() {
    const releaseId = document.getElementById('releaseToPromote').value;
    const radioStationId = document.getElementById('radioStation').value;
    const budget = document.getElementById('promotionBudget').value;

    if (!releaseId || !radioStationId || !budget) {
        ui.showNotification('Please fill all fields', 'error');
        return;
    }

    ui.socket.emit('promoteRelease', { releaseId, radioStationId, budget: parseInt(budget) });
    closeModal('promoteReleaseModal');
    
    // Clear form
    document.getElementById('releaseToPromote').value = '';
    document.getElementById('radioStation').value = '';
    document.getElementById('promotionBudget').value = '';
}

// Global functions for start screen - attach to window for HTML onclick access
window.startNewGame = function() {
    console.log('startNewGame clicked - creating UI');
    
    // Show loading screen with game initialization progress
    if (window.loadingScreen) {
        window.loadingScreen.show();
        
        // Simulate loading progress
        const stages = [
            { progress: 15, stage: 0, text: 'Loading game assets...' },
            { progress: 30, stage: 1, text: 'Initializing audio system...' },
            { progress: 50, stage: 2, text: 'Setting up game world simulation...' },
            { progress: 70, stage: 3, text: 'Generating artist database...' },
            { progress: 85, stage: 4, text: 'Building record label data...' },
            { progress: 100, stage: 5, text: 'Starting new game...' }
        ];
        
        let stageIndex = 0;
        const interval = setInterval(() => {
            if (stageIndex < stages.length) {
                window.loadingScreen.updateProgress(
                    stages[stageIndex].progress,
                    stages[stageIndex].stage,
                    stages[stageIndex].text
                );
                stageIndex++;
            } else {
                clearInterval(interval);
                // After loading is complete, show the game interface
                finishLoadingGame();
            }
        }, 400);
    } else {
        finishLoadingGame();
    }
};

function finishLoadingGame() {
    // Hide loading screen
    if (window.loadingScreen) {
        window.loadingScreen.hide();
    }
    
    // Hide start screen and show game interface
    document.getElementById('startScreen').style.display = 'none';
    document.getElementById('gameInterface').style.display = 'block';
    
    // Initialize the game UI
    if (!ui) {
        console.log('Creating new ElektroManiaUI');
        ui = new ElektroManiaUI();
        console.log('UI created, socket should connect...');
        // Wait for socket connection and game data
        setTimeout(() => {
            console.log('Game data after timeout:', ui.gameData ? 'received' : 'NOT received');
            if (ui.gameData) {
                ui.updateUI();
                ui.showNotification('New game started! Build your music empire!', 'success');
            } else {
                ui.showNotification('Waiting for game data...', 'info');
            }
        }, 2000);
    } else {
        ui.showNotification('New game started! Build your music empire!', 'success');
    }
}

window.loadGame = function() {
    console.log('loadGame clicked');
    
    // Show loading screen with loading progress
    if (window.loadingScreen) {
        window.loadingScreen.show();
        
        // Simulate loading progress
        const stages = [
            { progress: 20, stage: 0, text: 'Loading save file...' },
            { progress: 40, stage: 1, text: 'Restoring game state...' },
            { progress: 60, stage: 2, text: 'Reloading artist data...' },
            { progress: 80, stage: 3, text: 'Restoring label information...' },
            { progress: 100, stage: 4, text: 'Loading complete!' }
        ];
        
        let stageIndex = 0;
        const interval = setInterval(() => {
            if (stageIndex < stages.length) {
                window.loadingScreen.updateProgress(
                    stages[stageIndex].progress,
                    stages[stageIndex].stage,
                    stages[stageIndex].text
                );
                stageIndex++;
            } else {
                clearInterval(interval);
            }
        }, 300);
    }
    
    // Show the load game modal
    document.getElementById('loadGameModal').style.display = 'block';
    
    // Load save games list
    if (!ui) ui = new ElektroManiaUI();
    ui.loadSaveGames();
};

window.loadSpecificGame = function(saveId) {
    console.log('loadSpecificGame called with:', saveId);
    if (!ui) ui = new ElektroManiaUI();
    if (!ui || !ui.socket) {
        console.error('UI or socket not available');
        return;
    }
    ui.socket.emit('loadGame', { saveId });
    // Close modal after a short delay to allow the socket event to be sent
    setTimeout(() => {
        const modal = document.getElementById('loadGameModal');
        if (modal) modal.style.display = 'none';
    }, 100);
};

window.quitGame = function() {
    console.log('quitGame clicked');
    if (confirm('Are you sure you want to quit?')) {
        // Close socket connection
        if (ui && ui.socket) {
            ui.socket.disconnect();
        }
        
        // Reset UI
        ui = null;
    }
}

// Initialize the UI when the page loads
document.addEventListener('DOMContentLoaded', () => {
    // Don't auto-initialize - wait for user to start game
    console.log('ElektroMania ready to start!');
    
    // Initialize UI right away so button handlers can use it
    ui = new ElektroManiaUI();
    
    // Attach event listeners for start screen buttons (avoids SES issues with inline onclick)
    const btnNewGame = document.getElementById('btnNewGame');
    const btnLoadGame = document.getElementById('btnLoadGame');
    const btnQuitGame = document.getElementById('btnQuitGame');
    
    if (btnNewGame) {
        console.log('btnNewGame will use addEventListener for startNewGame');
        btnNewGame.addEventListener('click', startNewGame);
    }
    
    if (btnLoadGame) {
        btnLoadGame.addEventListener('click', loadGame);
    }
    
    if (btnQuitGame) {
        btnQuitGame.addEventListener('click', quitGame);
    }
});
