import express, { Request, Response } from 'express';
import { createServer } from 'http';
import { Server as SocketIOServer, Socket } from 'socket.io';
import cors from 'cors';
import path from 'path';
import { GameWorldSimulator } from './engine/GameWorldSimulator';
import { ImageServer } from './utils/ImageServer';
import { IGameData, IRelease, IArtist, IGameWorldEvent, IAchievement } from './types';
import * as fs from 'fs';
import * as mime from 'mime-types';

const app = express();
const server = createServer(app);

// Restrict CORS to known origins in production
const allowedOrigins = process.env.ALLOWED_ORIGINS 
  ? process.env.ALLOWED_ORIGINS.split(',')
  : ['http://localhost:3000', 'http://localhost:3005'];

const io = new SocketIOServer(server, {
  cors: {
    origin: process.env.NODE_ENV === 'production' ? allowedOrigins : '*',
    methods: ["GET", "POST"]
  }
});

app.use(cors());
app.use(express.json());

// Configure middleware to prevent caching
app.use((req, res, next) => {
  res.setHeader('Cache-Control', 'no-cache, no-store, must-revalidate');
  res.setHeader('Pragma', 'no-cache');
  res.setHeader('Expires', '0');
  next();
});

// Configure Express to handle JavaScript files correctly
app.use(express.static(path.join(__dirname, '../src/web/dist')));

// Initialize Image Server
const imageServer = new ImageServer();
app.use('/api', imageServer.app);

const gameEngine = new GameWorldSimulator();

// Socket.IO connection handling
io.on('connection', (socket: Socket) => {
  console.log('Client connected:', socket.id);

  // Send initial game data
  socket.emit('gameData', gameEngine.getGameData());

  // Handle game actions
  socket.on('createRelease', async (data: { artistId: string; title: string; genre: string }) => {
    try {
      const release = gameEngine.createRelease(data.artistId, data.title, data.genre);
      socket.emit('releaseCreated', release);
      io.emit('gameData', gameEngine.getGameData());
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  // Save/Load functionality
  socket.on('saveGame', async (data: { slot: string; gameData: IGameData }) => {
    try {
      await saveGameToFile(data.slot, data.gameData);
      socket.emit('gameSaved', { success: true });
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('loadGame', async (data: { saveId: string }) => {
    try {
      const saveData = await loadGameFromFile(data.saveId);
      if (saveData) {
        gameEngine.setGameData(saveData.gameData);
        socket.emit('gameLoaded', { success: true });
        io.emit('gameData', saveData.gameData);
      }
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('getSaveGames', async () => {
    try {
      const saveGames = await getSaveGamesList();
      socket.emit('saveGamesList', saveGames);
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('signArtist', async (data: { artistId: string }) => {
    try {
      const success = gameEngine.signArtist(data.artistId);
      socket.emit('artistSigned', { success });
      io.emit('gameData', gameEngine.getGameData());
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('trainArtist', async (data: { artistId: string; training_type: string }) => {
    try {
      const success = gameEngine.trainArtist(data.artistId, data.training_type);
      if (success) {
        socket.emit('artistTrained', { success });
        io.emit('gameData', gameEngine.getGameData());
      }
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('purchaseEquipment', async (data: { equipmentId: string }) => {
    try {
      const success = gameEngine.purchaseEquipment(data.equipmentId);
      if (success) {
        socket.emit('equipmentPurchased', { success });
        io.emit('gameData', gameEngine.getGameData());
      }
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('negotiateContract', async (data: { artistId: string; contractData: unknown }) => {
    try {
      const success = gameEngine.negotiateContract(data.artistId, data.contractData as any);
      if (success) {
        socket.emit('contractSigned', { success });
        io.emit('gameData', gameEngine.getGameData());
      }
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('promoteRelease', async (data: { releaseId: string; radioStationId: string; budget: number }) => {
    try {
      const success = gameEngine.promoteRelease(data.releaseId, data.radioStationId, data.budget);
      if (success) {
        socket.emit('releasePromoted', { success });
        io.emit('gameData', gameEngine.getGameData());
      }
    } catch (error: unknown) {
      const errorMessage = error instanceof Error ? error.message : 'Unknown error';
      socket.emit('error', { message: errorMessage });
    }
  });

  socket.on('disconnect', () => {
    console.log('Client disconnected:', socket.id);
  });
});

// Game engine event handling
gameEngine.on('initialized', (gameData: IGameData) => {
  io.emit('gameData', gameData);
});

gameEngine.on('updated', (gameData: IGameData) => {
  io.emit('gameData', gameData);
});

gameEngine.on('worldEvent', (event: IGameWorldEvent) => {
  io.emit('worldEvent', event);
});

gameEngine.on('releaseCreated', (release: IRelease) => {
  io.emit('releaseCreated', release);
});

gameEngine.on('artistSigned', (data: { artist: IArtist; label: any }) => {
  io.emit('artistSigned', data);
});

gameEngine.on('equipmentPurchased', (data: { equipment: any; label: any }) => {
  io.emit('equipmentPurchased', data);
});

gameEngine.on('contractSigned', (data: { contract: any; artist: IArtist; label: any }) => {
  io.emit('contractSigned', data);
});

gameEngine.on('releasePromoted', (data: { release: IRelease; radioStation: any; budget: number }) => {
  io.emit('releasePromoted', data);
});

gameEngine.on('artistTrained', (data: { artist: IArtist; training_type: string }) => {
  io.emit('artistTrained', data);
});

gameEngine.on('achievementUnlocked', (achievement: IAchievement) => {
  io.emit('achievementUnlocked', achievement);
});

// REST API endpoints
app.get('/api/game-data', (req: Request, res: Response) => {
  res.json(gameEngine.getGameData());
});

app.get('/api/artists', (req: Request, res: Response) => {
  const gameData = gameEngine.getGameData();
  res.json(gameData.artists);
});

app.get('/api/labels', (req: Request, res: Response) => {
  const gameData = gameEngine.getGameData();
  res.json(gameData.recordLabels);
});

app.get('/api/releases', (req: Request, res: Response) => {
  const gameData = gameEngine.getGameData();
  res.json(gameData.releases);
});

// Save/Load helper functions
const savesDir = path.join(process.cwd(), 'saves');

function ensureSavesDirectory() {
  if (!fs.existsSync(savesDir)) {
    fs.mkdirSync(savesDir, { recursive: true });
  }
}

async function saveGameToFile(slot: string, gameData: IGameData): Promise<void> {
  try {
    ensureSavesDirectory();
    const saveFile = path.join(savesDir, `save_${slot}_${Date.now()}.json`);
    const saveData = {
      id: path.basename(saveFile, '.json'),
      name: `Save ${slot} - ${new Date().toLocaleString()}`,
      date: new Date().toISOString(),
      gameData
    };
    fs.writeFileSync(saveFile, JSON.stringify(saveData, null, 2));
    console.log(`Game saved to: ${saveFile}`);
  } catch (error) {
    console.error('Save game error:', error);
    throw error;
  }
}

async function loadGameFromFile(saveId: string): Promise<any> {
  try {
    ensureSavesDirectory();
    const saveFile = path.join(savesDir, `${saveId}.json`);
    if (fs.existsSync(saveFile)) {
      const saveData = JSON.parse(fs.readFileSync(saveFile, 'utf8'));
      console.log(`Game loaded from: ${saveFile}`);
      return saveData;
    }
    throw new Error('Save file not found');
  } catch (error) {
    console.error('Load game error:', error);
    throw error;
  }
}

async function getSaveGamesList(): Promise<any[]> {
  try {
    ensureSavesDirectory();
    const saveFiles = fs.readdirSync(savesDir).filter(file => file.endsWith('.json'));
    const saveGames = saveFiles.map(file => {
      const filePath = path.join(savesDir, file);
      const saveData = JSON.parse(fs.readFileSync(filePath, 'utf8'));
      return saveData;
    });
    return saveGames.sort((a, b) => new Date(b.date).getTime() - new Date(a.date).getTime());
  } catch (error) {
    console.error('Get save games error:', error);
    return [];
  }
}

// Serve the web interface
app.get('/', (req: any, res: any) => {
  res.sendFile(path.join(__dirname, '../src/web/dist/index.html'));
});

// Serve the JavaScript file specifically
app.get('/dist/app.js', (req, res: any) => {
  res.setHeader('Content-Type', 'application/javascript');
  res.sendFile(path.join(__dirname, '../src/web/dist/app.js'));
});

const PORT = process.env.PORT || 3005;

async function startServer() {
  try {
    await gameEngine.initialize();
    
    // Start game loop
    setInterval(() => {
      gameEngine.update(1000);
    }, 1000);

    server.listen(PORT, () => {
      console.log(`ElektroMania Game Engine running on port ${PORT}`);
      console.log(`Web interface: http://localhost:${PORT}`);
    });
    
    // Emit initial game data to all connected clients
    io.emit('gameData', gameEngine.getGameData());
  } catch (error: any) {
    console.error('Failed to start server:', error);
    process.exit(1);
  }
}

startServer();
