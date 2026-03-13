import { EventEmitter } from 'events';
import { IGameData, IArtist, IRelease, IRecordLabel, IEquipment, IRadioStation, IChart, IContract, IExpense, IReleaseTrack, IMusicStore, IStoreRelease, ITransaction, IGameWorldEvent } from '../types';
import { IGameEngine } from './IGameEngine';

export class GameWorldSimulator extends EventEmitter implements IGameEngine {
  private gameData: IGameData;
  private simulationInterval: NodeJS.Timeout | null = null;

  constructor() {
    super();
    this.gameData = this.createInitialGameData();
  }

  private createInitialGameData(): IGameData {
    return {
      artists: [],
      releases: [],
      recordLabels: [],
      equipment: [],
      radio_stations: [],
      charts: [],
      contracts: [],
      expenses: [],
      events: [],
      achievements: [],
      player: {
        id: 'player',
        name: 'Player',
        money: 50000,
        labelId: '',
        reputation: 50,
        date: new Date(),
        experience: 0,
        level: 1
      },
      gameDate: new Date(2024, 0, 1)
    };
  }

  async initialize(): Promise<void> {
    // Load real data from converted JSON files
    try {
      const fs = require('fs').promises;
      const path = require('path');
      
      // Load artists - data is in project root, not src folder
      const artistsData = await fs.readFile(path.join(process.cwd(), 'data/artists.json'), 'utf8');
      this.gameData.artists = JSON.parse(artistsData);
      
      // Load releases
      const releasesData = await fs.readFile(path.join(process.cwd(), 'data/releases.json'), 'utf8');
      this.gameData.releases = JSON.parse(releasesData);
      
      // Load record labels
      const labelsData = await fs.readFile(path.join(process.cwd(), 'data/recordLabels.json'), 'utf8');
      this.gameData.recordLabels = JSON.parse(labelsData);
      
      // Load equipment
      const equipmentData = await fs.readFile(path.join(process.cwd(), 'data/equipment.json'), 'utf8');
      this.gameData.equipment = JSON.parse(equipmentData);
      
      // Load radio stations
      const radioData = await fs.readFile(path.join(process.cwd(), 'data/radioStations.json'), 'utf8');
      this.gameData.radio_stations = JSON.parse(radioData);
      
      // Load genres
      const genresData = await fs.readFile(path.join(process.cwd(), 'data/genres.json'), 'utf8');
      const genres = JSON.parse(genresData);
      
      // Create charts from genres
      this.gameData.charts = genres.map((genre: any, index: number) => ({
        id: this.generateId(),
        name: `${genre.name} Chart`,
        genre: genre.name,
        entries: []
      }));
      
      // Set up player label
      if (this.gameData.recordLabels.length > 0) {
        this.gameData.player.labelId = this.gameData.recordLabels[0].id;
        this.gameData.recordLabels[0].is_ai = false; // First label is player's
      }
      
      console.log(`Loaded ${this.gameData.artists.length} artists, ${this.gameData.releases.length} releases, ${this.gameData.recordLabels.length} labels`);
    } catch (error) {
      console.error('Failed to load game data:', error);
    }
  }

  update(deltaTime: number): void {
    // Update game simulation
    this.advanceTime();
    this.simulateArtistActivities();
    this.updateReleaseSales();
    this.processExpenses();
    this.updateCharts();
    this.simulateAILabels();
    this.checkAchievements();
    // Calculate release sales (from Pascal algorithm)
    this.calculateReleaseSales();
    this.emit('simulationUpdate', this.gameData);
  }

  async save(): Promise<void> {
    // Save game logic here
  }

  async load(): Promise<void> {
    // Load game logic here
  }

  getGameData(): IGameData {
    return this.gameData;
  }

  setGameData(data: IGameData): void {
    this.gameData = data;
    
    // Ensure dates are Date objects
    if (typeof this.gameData.gameDate === 'string') {
      this.gameData.gameDate = new Date(this.gameData.gameDate);
    }
    if (typeof this.gameData.player.date === 'string') {
      this.gameData.player.date = new Date(this.gameData.player.date);
    }
    
    // Ensure release dates are Date objects
    this.gameData.releases.forEach(release => {
      if (typeof release.releaseDate === 'string') {
        release.releaseDate = new Date(release.releaseDate);
      }
    });
    
    // Ensure contract dates are Date objects
    this.gameData.contracts.forEach(contract => {
      if (typeof contract.signing_date === 'string') {
        contract.signing_date = new Date(contract.signing_date);
      }
      if (typeof contract.end_date === 'string') {
        contract.end_date = new Date(contract.end_date);
      }
    });
    
    // Ensure expense dates are Date objects
    this.gameData.expenses.forEach(expense => {
      if (typeof expense.date === 'string') {
        expense.date = new Date(expense.date);
      }
    });
    
    this.emit('dataLoaded', this.gameData);
  }

  startSimulation(): void {
    if (this.simulationInterval) {
      clearInterval(this.simulationInterval);
    }

    this.simulationInterval = setInterval(() => {
      this.advanceTime();
      this.simulateArtistActivities();
      this.updateReleaseSales();
      this.processExpenses();
      this.updateCharts();
      this.simulateAILabels();
      this.checkAchievements();
      this.emit('simulationUpdate', this.gameData);
    }, 5000); // Update every 5 seconds
  }

  stopSimulation(): void {
    if (this.simulationInterval) {
      clearInterval(this.simulationInterval);
      this.simulationInterval = null;
    }
  }

  private advanceTime(): void {
    // Advance 1 day
    this.gameData.gameDate = new Date(this.gameData.gameDate.getTime() + 24 * 60 * 60 * 1000);
    this.gameData.player.date = this.gameData.gameDate;
  }

  private simulateArtistActivities(): void {
    this.gameData.artists.forEach(artist => {
      // Random events for artists
      if (Math.random() < 0.1) {
        artist.popularity = Math.min(100, artist.popularity + Math.floor(Math.random() * 5));
        artist.happiness = Math.max(0, Math.min(100, artist.happiness + Math.floor(Math.random() * 11) - 5));
        artist.energy = Math.max(0, Math.min(100, artist.energy + Math.floor(Math.random() * 11) - 5));
      }

      // Training progress
      if (artist.training_progress > 0) {
        artist.training_progress = Math.max(0, artist.training_progress - 5);
        if (artist.training_progress === 0) {
          artist.skill = Math.min(100, artist.skill + 2);
          this.emit('artistTrainingComplete', artist);
        }
      }
    });
  }

  private updateReleaseSales(): void {
    this.gameData.releases.forEach(release => {
      // Ensure releaseDate is a Date object
      if (typeof release.releaseDate === 'string') {
        release.releaseDate = new Date(release.releaseDate);
      }
      
      if (release.sales > 0) {
        // Sales decay over time
        const daysSinceRelease = Math.floor((this.gameData.gameDate.getTime() - release.releaseDate.getTime()) / (1000 * 60 * 60 * 24));
        const salesDecay = Math.max(0.1, 1 - (daysSinceRelease * 0.01));
        const dailySales = Math.floor(release.sales * 0.1 * salesDecay);
        release.sales += dailySales;
      }
    });
  }

  createRelease(artistId: string, title: string, genre: string): IRelease {
    const artist = this.gameData.artists.find(a => a.id === artistId);
    if (!artist) {
      throw new Error('Artist not found');
    }

    const release: IRelease = {
      id: this.generateId(),
      title,
      artistId,
      labelId: this.gameData.player.labelId,
      releaseDate: new Date(this.gameData.gameDate),
      genre,
      rating: {
        rating_overall: Math.floor(Math.random() * 30) + 50,
        rating_melody: Math.floor(Math.random() * 30) + 50,
        rating_songquality: Math.floor(Math.random() * 30) + 50,
        rating_recordquality: Math.floor(Math.random() * 30) + 50,
        rating_variation: Math.floor(Math.random() * 30) + 50,
        rating_originality: Math.floor(Math.random() * 30) + 50
      },
      sales: 0,
      price: 9.99,
      promotion_budget: 0,
      chart_positions: new Map(),
      
      // Enhanced fields
      format: 'Digital',
      tracklist: this.generateDefaultTracklist(title, artist.name),
      totalLength: 0, // Will be calculated below
      isDemo: false,
      variousArtists: false
    };

    // Calculate total length
    release.totalLength = release.tracklist.reduce((sum, track) => sum + track.length, 0);

    this.gameData.releases.push(release);
    this.emit('releaseCreated', release);
    return release;
  }

  private generateDefaultTracklist(title: string, artistName: string): IReleaseTrack[] {
    const tracks = [];
    
    // Main track
    tracks.push({
      id: this.generateId(),
      title: title,
      version: 'Original Mix',
      artist: artistName,
      length: Math.floor(Math.random() * 180) + 240, // 4-7 minutes
      bpm: Math.floor(Math.random() * 40) + 120
    });

    // Add some remixes randomly
    const remixCount = Math.floor(Math.random() * 3) + 1; // 1-3 remixes
    for (let i = 0; i < remixCount; i++) {
      tracks.push({
        id: this.generateId(),
        title: title,
        version: `${this.getRandomRemixer()} Remix`,
        artist: artistName,
        length: Math.floor(Math.random() * 120) + 300, // 5-7 minutes for remixes
        bpm: Math.floor(Math.random() * 40) + 120
      });
    }

    return tracks;
  }

  private getRandomRemixer(): string {
    const remixers = [
      'Club Mix', 'Radio Edit', 'Extended Mix', 'Dub Mix', 
      'Instrumental', 'Acoustic', 'Techno Remix', 'House Mix'
    ];
    return remixers[Math.floor(Math.random() * remixers.length)];
  }

  signArtist(artistId: string): boolean {
    const artist = this.gameData.artists.find(a => a.id === artistId);
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    
    if (!artist || !playerLabel || artist.labelId) {
      return false;
    }

    artist.labelId = playerLabel.id;
    if (!playerLabel.artists.includes(artistId)) {
      playerLabel.artists.push(artistId);
    }

    this.emit('artistSigned', { artist, label: playerLabel });
    return true;
  }

  trainArtist(artistId: string, training_type: string): boolean {
    const artist = this.gameData.artists.find(a => a.id === artistId);
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    
    if (!artist || !playerLabel || artist.labelId !== playerLabel.id) {
      return false;
    }

    const trainingCost = 1000;
    if (playerLabel.money < trainingCost) {
      return false;
    }

    playerLabel.money -= trainingCost;
    artist.training_progress = 25;

    this.addExpense('salary', trainingCost, `Training for ${artist.name}`, new Date());
    this.emit('artistTrained', { artist, training_type });
    return true;
  }

  purchaseEquipment(equipmentId: string): boolean {
    const equipment = this.gameData.equipment.find(e => e.id === equipmentId);
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    
    if (!equipment || !playerLabel || equipment.owned) {
      return false;
    }

    if (playerLabel.money < equipment.price) {
      return false;
    }

    playerLabel.money -= equipment.price;
    equipment.owned = true;
    
    this.addExpense('equipment', equipment.price, `Purchased ${equipment.name}`, new Date());
    this.emit('equipmentPurchased', { equipment, label: playerLabel });
    return true;
  }

  negotiateContract(artistId: string, contractData: Partial<IContract>): boolean {
    // Validate input parameters
    if (!artistId || typeof artistId !== 'string') {
      throw new Error('Invalid artist ID');
    }
    
    // Validate contract data if provided
    if (contractData.duration !== undefined && (contractData.duration < 1 || contractData.duration > 120)) {
      throw new Error('Contract duration must be between 1 and 120 months');
    }
    if (contractData.advance !== undefined && contractData.advance < 0) {
      throw new Error('Contract advance cannot be negative');
    }
    if (contractData.royalty_rate !== undefined && (contractData.royalty_rate < 0 || contractData.royalty_rate > 1)) {
      throw new Error('Royalty rate must be between 0 and 1');
    }

    const artist = this.gameData.artists.find(a => a.id === artistId);
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    
    if (!artist || !playerLabel || artist.labelId) {
      return false;
    }

    const contract: IContract = {
      id: this.generateId(),
      artistId: artistId,
      labelId: playerLabel.id,
      type: contractData.type || 'exclusive',
      duration: contractData.duration || 12,
      advance: contractData.advance || 5000,
      royalty_rate: contractData.royalty_rate || 0.15,
      signing_date: new Date(),
      end_date: new Date(Date.now() + (contractData.duration || 12) * 30 * 24 * 60 * 60 * 1000),
      status: 'active'
    };

    artist.labelId = playerLabel.id;
    if (!playerLabel.artists.includes(artistId)) {
      playerLabel.artists.push(artistId);
    }

    this.gameData.contracts.push(contract);
    this.emit('contractNegotiated', { artist, contract, label: playerLabel });
    return true;
  }

  promoteRelease(releaseId: string, radioStationId: string, budget: number): boolean {
    const release = this.gameData.releases.find(r => r.id === releaseId);
    const radioStation = this.gameData.radio_stations.find(rs => rs.id === radioStationId);
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    
    if (!release || !radioStation || !playerLabel || playerLabel.money < budget) {
      return false;
    }

    playerLabel.money -= budget;
    release.promotion_budget += budget;
    
    // Increase sales based on promotion
    const salesBoost = Math.floor(budget / 100) * 50;
    release.sales += salesBoost;

    this.addExpense('marketing', budget, `Promotion for ${release.title} on ${radioStation.name}`, new Date());
    this.emit('releasePromoted', { release, radioStation, budget });
    return true;
  }

  private updateCharts(): void {
    this.gameData.charts.forEach(chart => {
      // Get releases for this chart's genre
      const eligibleReleases = this.gameData.releases.filter(r => 
        r.genre === chart.genre || chart.genre === 'Electronic'
      );
      
      // Sort by sales and popularity
      const sortedReleases = eligibleReleases.sort((a, b) => {
        const artistA = this.gameData.artists.find(ar => ar.id === a.artistId);
        const artistB = this.gameData.artists.find(ar => ar.id === b.artistId);
        
        const scoreA = a.sales * 0.7 + (artistA?.popularity || 0) * 0.3;
        const scoreB = b.sales * 0.7 + (artistB?.popularity || 0) * 0.3;
        
        return scoreB - scoreA;
      });

      // Update chart entries
      chart.entries = sortedReleases.slice(0, 40).map((release, index) => {
        const existingEntry = chart.entries.find(e => e.release_id === release.id);
        return {
          release_id: release.id,
          position: index + 1,
          previous_position: existingEntry?.position || index + 1,
          weeks_on_chart: existingEntry ? existingEntry.weeks_on_chart + 1 : 1
        };
      });
    });
  }

  private addExpense(type: IExpense['type'], amount: number, description: string, date: Date, recurring: boolean = false): void {
    const expense: IExpense = {
      id: this.generateId(),
      type,
      amount,
      description,
      date,
      recurring
    };
    this.gameData.expenses.push(expense);
  }

  private processExpenses(): void {
    const playerLabel = this.gameData.recordLabels.find(l => l.id === this.gameData.player.labelId);
    if (!playerLabel) return;

    const today = new Date(this.gameData.gameDate);
    
    this.gameData.expenses.forEach(expense => {
      if (expense.recurring) {
        // Ensure expense.date is a Date object
        const expenseDate = expense.date instanceof Date ? expense.date : new Date(expense.date);
        const daysSinceLastExpense = Math.floor((today.getTime() - expenseDate.getTime()) / (1000 * 60 * 60 * 24));
        
        if (daysSinceLastExpense >= 30) { // Monthly recurring expenses
          playerLabel.money -= expense.amount;
          expense.date = new Date(today);
        }
      }
    });

    // Process equipment maintenance
    this.gameData.equipment.forEach(equipment => {
      if (equipment.owned) {
        // Use last maintenance date or creation date as baseline
        const lastMaintenance = equipment.lastMaintenanceDate 
          ? new Date(equipment.lastMaintenanceDate) 
          : today;
        const daysSinceLastMaintenance = Math.floor((today.getTime() - lastMaintenance.getTime()) / (1000 * 60 * 60 * 24));
        
        if (daysSinceLastMaintenance >= 90) { // Quarterly maintenance
          playerLabel.money -= equipment.maintenance_cost;
          this.addExpense('maintenance', equipment.maintenance_cost, `Maintenance for ${equipment.name}`, new Date());
          // Update last maintenance date
          equipment.lastMaintenanceDate = today;
        }
      }
    });
  }

  private simulateAILabels(): void {
    this.gameData.recordLabels.forEach(label => {
      if (label.is_ai) {
        // AI labels sign artists randomly
        if (Math.random() < 0.05) {
          const unsignedArtists = this.gameData.artists.filter(a => !a.labelId);
          if (unsignedArtists.length > 0) {
            const artist = unsignedArtists[Math.floor(Math.random() * unsignedArtists.length)];
            artist.labelId = label.id;
            label.artists.push(artist.id);
          }
        }

        // AI labels create releases
        if (Math.random() < 0.03 && label.artists.length > 0) {
          const artistId = label.artists[Math.floor(Math.random() * label.artists.length)];
          const artist = this.gameData.artists.find(a => a.id === artistId);
          if (artist) {
            this.createRelease(artistId, `AI Release ${Math.floor(Math.random() * 1000)}`, artist.genre);
          }
        }
      }
    });
  }

  private checkAchievements(): void {
    // Achievement checking logic here
  }

  private generateId(): string {
    return Math.random().toString(36).substr(2, 9);
  }

  /**
   * CalculatePotentialBuyers - Helper function from Pascal
   * Returns potential buyers based on release rating (1-100)
   * Rating ranges from Pascal:
   * 95-100: 1-14000
   * 90-94: 1-12500
   * 80-89: 1-8250
   * 70-79: 1-4550
   * 50-69: 1-2250
   * 40-49: 1-1150
   * 30-39: 1-750
   * 20-29: 1-470
   * 10-19: 1-250
   * 1-9: 1-100
   */
  private calculatePotentialBuyers(rating: number): number {
    if (rating >= 95) return 1 + Math.floor(Math.random() * 14000);
    if (rating >= 90) return 1 + Math.floor(Math.random() * 12500);
    if (rating >= 80) return 1 + Math.floor(Math.random() * 8250);
    if (rating >= 70) return 1 + Math.floor(Math.random() * 4550);
    if (rating >= 50) return 1 + Math.floor(Math.random() * 2250);
    if (rating >= 40) return 1 + Math.floor(Math.random() * 1150);
    if (rating >= 30) return 1 + Math.floor(Math.random() * 750);
    if (rating >= 20) return 1 + Math.floor(Math.random() * 470);
    if (rating >= 10) return 1 + Math.floor(Math.random() * 250);
    if (rating >= 1) return 1 + Math.floor(Math.random() * 100);
    return 0;
  }

  /**
   * CalculateTotalPrice - Helper function from Pascal
   * Calculates price based on format (digital or physical)
   */
  private calculateTotalPrice(store: IMusicStore, storeRelease: IStoreRelease, release: IRelease): number {
    const isDigital = release.format === 'Digital';
    
    if (isDigital && store.digitalFormats && store.digitalFormats.length > 0) {
      const formatIndex = Math.floor(Math.random() * store.digitalFormats.length);
      const pricePerTrack = store.digitalFormats[formatIndex].pricePerTrack;
      const trackCount = release.tracklist.length;
      return pricePerTrack * trackCount;
    } else if (!isDigital) {
      return storeRelease.physicalCopyPrice;
    }
    return 0;
  }

  /**
   * CalculateReleaseSale - Ported from Pascal Engine_GameWorldSimulator.pas
   * Calculates sales for a release at a music store
   */
  calculateReleaseSales(): void {
    const date = this.gameData.gameDate;
    
    // Iterate through all music stores
    for (const store of this.gameData.musicStores || []) {
      if (!store.isActive) continue;
      
      // Get releases stocked at this store
      for (const storeRelease of store.stock || []) {
        const release = this.gameData.releases.find(r => r.id === storeRelease.releaseId);
        if (!release) continue;
        
        // Skip CD-R releases
        if ((release as any).cDRFlag) continue;
        
        // Quick calculate ratings (use existing rating)
        const ratingData = release.rating;
        const isDigital = release.format === 'Digital';
        
        // Calculate potential buyers
        let potentialBuyers: number;
        if (isDigital) {
          potentialBuyers = this.calculatePotentialBuyers(ratingData.rating_overall);
        } else {
          potentialBuyers = storeRelease.physicalCopies;
        }
        
        if (potentialBuyers <= 0) continue;
        
        // Calculate total price
        const totalPrice = this.calculateTotalPrice(store, storeRelease, release);
        
        if (totalPrice <= 0) continue;
        
        // Process sales and distribute revenue
        const totalSales = potentialBuyers * totalPrice;
        
        // Reduce physical stock
        if (!isDigital && storeRelease.physicalCopies >= potentialBuyers) {
          storeRelease.physicalCopies -= potentialBuyers;
        } else if (!isDigital) {
          // Not enough stock - create restock event
          potentialBuyers = storeRelease.physicalCopies;
          storeRelease.physicalCopies = 0;
          storeRelease.nextRestockDate = new Date(date.getTime() + (7 + Math.floor(Math.random() * 14)) * 24 * 60 * 60 * 1000);
          
          // Add restock event
          this.addWorldEvent(storeRelease.nextRestockDate, 'Store Restock', false, 0, 0, `Restocking ${release.title}`);
        }
        
        // Distribute revenue between label and artist
        this.distributeRevenue(release, store, potentialBuyers, totalPrice, date);
        
        // Update total copies sold
        release.sales += Math.floor(potentialBuyers);
      }
    }
  }

  /**
   * DistributeRevenue - Helper from Pascal
   * Splits revenue between label and artist based on contract
   */
  private distributeRevenue(release: IRelease, store: IMusicStore, units: number, unitPrice: number, date: Date): void {
    const totalSales = units * unitPrice;
    const label = this.gameData.recordLabels.find(l => l.id === release.labelId);
    const artist = this.gameData.artists.find(a => a.id === release.artistId);
    
    if (!label) return;
    
    // Find contract to determine royalty split
    const contract = this.gameData.contracts.find(c => 
      c.artistId === release.artistId && 
      c.labelId === release.labelId &&
      c.status === 'active'
    );
    
    let labelCut: number;
    let artistCut: number;
    
    if (contract && artist) {
      // Use contract royalty rates
      labelCut = totalSales * (1 - contract.royalty_rate);
      artistCut = totalSales * contract.royalty_rate;
      artist.money = (artist.money || 0) + Math.floor(artistCut);
    } else if (artist) {
      // Default 50/50 split
      labelCut = totalSales * 0.5;
      artistCut = totalSales * 0.5;
      artist.money = (artist.money || 0) + Math.floor(artistCut);
    } else {
      // No artist - label gets all
      labelCut = totalSales;
    }
    
    // Update label money
    label.money = (label.money || 0) + Math.floor(labelCut);
    
    // Record financial transaction
    this.recordFinancialTransaction(
      date,
      `Sales: ${artist?.name || 'Unknown'} - ${release.title} (${store.name})`,
      label.name,
      1, // income
      Math.floor(labelCut)
    );
  }

  /**
   * RecordFinancialTransaction - From Pascal
   * Records financial transactions
   */
  private recordFinancialTransaction(date: Date, description: string, source: string, direction: number, amount: number): void {
    const transaction: ITransaction = {
      id: this.generateId(),
      date,
      description,
      source,
      direction,
      amount
    };
    
    // Store transaction in expenses (as income or expense based on direction)
    if (direction === -1) {
      this.addExpense('rent', amount, description, date);
    }
  }

  /**
   * AddWorldEvent - Helper from Pascal
   */
  private addWorldEvent(date: Date, title: string, visible: boolean, eventType: number, indexData: number, text: string): void {
    const event: IGameWorldEvent = {
      id: this.generateId(),
      date,
      title,
      visible,
      eventType,
      indexData,
      text
    };
    this.gameData.events.push(event);
    this.emit('worldEvent', event);
  }

  // World events
  generateWorldEvent(): void {
    const events = [
      {
        title: 'New Music Trend',
        text: 'A new music trend is emerging in the scene!',
        impact: 'positive'
      },
      {
        title: 'Economic Downturn',
        text: 'The music industry is experiencing a slowdown.',
        impact: 'negative'
      },
      {
        title: 'Festival Season',
        text: 'Festival season is boosting music sales!',
        impact: 'positive'
      }
    ];

    const event = events[Math.floor(Math.random() * events.length)];
    this.emit('worldEvent', {
      ...event,
      date: new Date(this.gameData.gameDate)
    });
  }
}
