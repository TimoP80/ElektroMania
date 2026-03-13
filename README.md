# ElektroMania Game Engine - Node.js Implementation

A modern Node.js implementation of the ElektroMania music industry simulation game engine with a web-based graphical interface.

## Features

- **Game Engine Core**: TypeScript-based game engine with world simulation
- **Real-time Updates**: Socket.IO for live game state synchronization
- **Modern Web UI**: Responsive, gradient-based interface with real-time updates
- **REST API**: RESTful endpoints for game data access
- **Artist Management**: Sign artists and manage their careers
- **Release Creation**: Create and manage music releases
- **World Events**: Dynamic world events that affect the game state
- **Economic Simulation**: Money, reputation, and sales tracking

## Quick Start

1. **Install Dependencies**
   ```bash
   npm install
   ```

2. **Build the Project**
   ```bash
   npm run build
   ```

3. **Start the Development Server**
   ```bash
   npm run dev
   ```

4. **Access the Game**
   - Open your browser and navigate to `http://localhost:3000`
   - The game interface will load with real-time updates

## Available Scripts

- `npm run dev` - Start development server with hot reload
- `npm run build` - Build TypeScript to JavaScript
- `npm run start` - Start production server
- `npm run web` - Start webpack dev server for frontend
- `npm run build-web` - Build frontend for production
- `npm run test` - Run tests
- `npm run lint` - Run ESLint
- `npm run clean` - Clean build directories

## Project Structure

```
src/
├── engine/           # Game engine core
│   └── GameWorldSimulator.ts
├── types/            # TypeScript type definitions
│   └── index.ts
├── web/              # Web interface
│   ├── index.html
│   ├── app.js
│   └── dist/         # Built frontend
├── index.ts          # Main server entry point
└── utils/            # Utility functions
```

## Game Mechanics

### Core Systems

1. **World Simulation**: The game world advances 1 day per second in real-time
2. **Artist System**: Artists have skill, popularity, and can be signed to labels
3. **Release System**: Create music releases with ratings and sales tracking
4. **Economic System**: Manage money, reputation, and label finances
5. **Event System**: Random world events that affect the game state

### Player Actions

- **Sign Artists**: Add unsigned artists to your label
- **Create Releases**: Produce new music releases with your signed artists
- **Monitor Stats**: Track your label's performance and finances
- **Respond to Events**: World events create opportunities and challenges

## API Endpoints

### REST API

- `GET /api/game-data` - Get complete game state
- `GET /api/artists` - Get all artists
- `GET /api/labels` - Get all record labels
- `GET /api/releases` - Get all releases

### Socket.IO Events

**Client to Server:**
- `createRelease` - Create a new release
- `signArtist` - Sign an artist to your label

**Server to Client:**
- `gameData` - Updated game state
- `worldEvent` - New world event
- `releaseCreated` - Release creation confirmation
- `artistSigned` - Artist signing confirmation
- `error` - Error messages

## Technology Stack

- **Backend**: Node.js, TypeScript, Express, Socket.IO
- **Frontend**: Vanilla JavaScript, HTML5, CSS3
- **Build Tools**: Webpack, TypeScript Compiler
- **Real-time**: Socket.IO for live updates
- **Styling**: Modern CSS with gradients and animations

## Development

### Adding New Features

1. **Game Logic**: Add new methods to `GameWorldSimulator.ts`
2. **UI Components**: Update `index.html` and `app.js`
3. **API**: Add new endpoints in `index.ts`
4. **Types**: Update TypeScript interfaces in `types/index.ts`

### Game Balance

Adjust game parameters in `GameWorldSimulator.ts`:
- Artist skill and popularity ranges
- Release rating calculations
- Economic multipliers
- Event probabilities

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

MIT License - see LICENSE file for details

## Future Roadmap

- [ ] Database persistence with SQLite
- [ ] Multiplayer support
- [ ] Advanced AI for competing labels
- [ ] Music streaming simulation
- [ ] Tour management system
- [ ] Social media integration
- [ ] Mobile app version
- [ ] Advanced analytics dashboard
