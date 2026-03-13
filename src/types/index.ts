export interface IReleaseRating {
  rating_overall: number;
  rating_melody: number;
  rating_songquality: number;
  rating_recordquality: number;
  rating_variation: number;
  rating_originality: number;
}

export interface IEquipment {
  id: string;
  name: string;
  type: 'hardware' | 'software';
  category: string;
  quality: number;
  price: number;
  maintenance_cost: number;
  owned: boolean;
  lastMaintenanceDate?: Date;
}

export interface IContract {
  id: string;
  artistId: string;
  labelId: string;
  type: 'exclusive' | 'non-exclusive' | 'single';
  duration: number; // in months
  advance: number;
  royalty_rate: number; // percentage
  signing_date: Date;
  end_date: Date;
  status: 'active' | 'expired' | 'terminated';
}

export interface IRadioStation {
  id: string;
  name: string;
  genre: string;
  reach: number;
  cost_per_play: number;
  playlist_slots: number;
}

export interface IChart {
  id: string;
  name: string;
  genre: string;
  entries: Array<{
    release_id: string;
    position: number;
    previous_position: number;
    weeks_on_chart: number;
  }>;
}

export interface IExpense {
  id: string;
  type: 'equipment' | 'marketing' | 'salary' | 'rent' | 'maintenance';
  amount: number;
  description: string;
  date: Date;
  recurring: boolean;
}

export interface IMusicStore {
  id: string;
  name: string;
  country: string;
  city: string;
  aboutUs: string;
  established: string; // Date string
  medium: string[]; // vinyl, cd, digital
  genre: string[];
  reach: number;
  isActive: boolean;
  // Digital format pricing from Pascal
  digitalFormats?: IDigitalFormat[];
  // Store inventory
  stock?: IStoreRelease[];
}

export interface IDigitalFormat {
  name: string;
  pricePerTrack: number;
}

export interface IStoreRelease {
  releaseId: string;
  physicalCopies: number;
  physicalCopyPrice: number;
  nextRestockDate?: Date;
}

export interface ITransaction {
  id: string;
  date: Date;
  description: string;
  source: string;
  direction: number; // 1 = income, -1 = expense
  amount: number;
}

export interface IPlayerRecordCollectionEntry {
  releaseId: string;
  condition: number; // 0-100
  format: string;
  bitrate?: number;
  shippingDate: Date;
  addedDate: Date;
}

export interface IPlayerRecordCollection {
  entries: IPlayerRecordCollectionEntry[];
}

export interface IArtistMember {
  id: string;
  firstName: string;
  lastName: string;
  fullName: string;
  birthYear: number;
  bio?: string;
  bandLeader: boolean;
  joinYear: number;
  leaveYear?: number;
  handle: string;
  gender: 'male' | 'female';
  country: string;
  city?: string;
  email?: string;
  favouriteGenre?: string;
  primaryRole: string;
  secondaryRole?: string;
  skills: {
    turntables: number;
    playing: number;
    stagePresence: number;
    mixing: number;
    composing: number;
    hardware: number;
    software: number;
    business: number;
  };
  photo?: string;
}

export interface IArtist {
  id: string;
  name: string;
  type: 'solo' | 'band';
  country: string;
  genre: string;
  popularity: number;
  skill: number;
  labelId?: string;
  contractId?: string;
  happiness: number;
  energy: number;
  training_progress: number;
  startYear: number;
  members?: IArtistMember[];
  photo?: string; // For solo artists or band photos
  money?: number;
}

export interface IRecordLabel {
  id: string;
  name: string;
  country: string;
  reputation: number;
  money: number;
  artists: string[];
  equipment: string[];
  expenses: string[];
  is_ai?: boolean;
}

export interface IReleaseTrack {
  id: string;
  title: string;
  version: string;
  artist: string;
  length: number; // in seconds
  bpm?: number;
  featuring?: string;
}

export interface IRelease {
  id: string;
  title: string;
  artistId: string;
  labelId: string;
  releaseDate: Date;
  genre: string;
  subgenre?: string;
  rating: IReleaseRating;
  sales: number;
  price: number;
  promotion_budget: number;
  chart_positions: Map<string, number>;
  
  // Additional fields from original data
  format: 'Vinyl' | 'CD' | 'Digital' | 'Maxi' | 'Album' | 'Single';
  formatSubtype?: string;
  tracklist: IReleaseTrack[];
  totalLength: number; // total length in seconds
  retailPrice?: number;
  isDemo: boolean;
  releaseCode?: string;
  variousArtists: boolean;
  compilationVolume?: number;
  releaseNumber?: number;
  labelHypeText?: string;
}

export interface IPlayer {
  id: string;
  name: string;
  money: number;
  labelId: string;
  reputation: number;
  date: Date;
  experience: number;
  level: number;
}

export interface IGameWorldEvent {
  id: string;
  date: Date;
  title: string;
  visible: boolean;
  eventType: number;
  indexData: number;
  text?: string;
}

export interface IAchievement {
  id: string;
  name: string;
  description: string;
  requirement: string;
  progress: number;
  completed: boolean;
  unlocked_date?: Date;
}

export interface IGameData {
  gameDate: Date;
  releases: IRelease[];
  recordLabels: IRecordLabel[];
  artists: IArtist[];
  player: IPlayer;
  events: IGameWorldEvent[];
  equipment: IEquipment[];
  contracts: IContract[];
  radio_stations: IRadioStation[];
  charts: IChart[];
  expenses: IExpense[];
  achievements: IAchievement[];
  // From Pascal
  musicStores?: IMusicStore[];
  transactions?: ITransaction[];
}

export interface IGameEngine {
  initialize(): Promise<void>;
  update(deltaTime: number): void;
  save(): Promise<void>;
  load(): Promise<void>;
  getGameData(): IGameData;
  
  // New game actions
  purchaseEquipment(equipmentId: string): boolean;
  negotiateContract(artistId: string, contractData: Partial<IContract>): boolean;
  promoteRelease(releaseId: string, radioStationId: string, budget: number): boolean;
  trainArtist(artistId: string, training_type: string): boolean;
  updateCharts(): void;
  processExpenses(): void;
  
  // Simulation methods (from Pascal)
  simulateNewMusicShops(date: string): void;
  simulateNewLabels(date: string): void;
  simulateLabelDeactivation(date: string): void;
  simulateNewArtists(date: string): void;
  simulateNewReleases(date: string): void;
  checkLabelSchedules(date: string): void;
  calculateReleaseSales(): void;
  addMoneyToPlayer(amount: number, entity: string): void;
  removeMoneyFromPlayer(amount: number, entity: string): void;
  recordFinancialTransaction(date: Date, description: string, source: string, direction: number, amount: number): void;
}
