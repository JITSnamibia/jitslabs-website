# 🎮 Jits Labs - Complete Multiplayer Chess System

## 🎉 What's Included

### ✅ Fully Functional Features:

1. **Multiplayer Chess Game**
   - ♟️ Full chess.js integration with ALL official rules
   - Login/Register system with secure authentication
   - Real-time game updates (polls every 2 seconds)
   - ELO rating system (1200 starting rating)
   - Game lobby with available games
   - Move history display
   - Check/checkmate/stalemate detection
   - En passant, castling, pawn promotion
   - Beautiful UI matching your site theme

2. **Additional Games**
   - 🚀 Space Invaders shooter
   - 🎲 Enhanced 3D Cube Explorer (Three.js)
   - ✨ Advanced Particle Sandbox

3. **Infrastructure**
   - Cloudflare D1 database (fully initialized)
   - RESTful API with authentication
   - Secure session management
   - ELO calculation system

## 🚀 Quick Deploy

### 1. Deploy to Cloudflare

```bash
cd jitslabs-website
wrangler deploy
```

That's it! The database is already set up and will automatically connect.

### 2. Access Your Site

After deployment, your chess game will be live at:
- `https://jitslabs-website.jits-namibia.workers.dev/games/chess.html`
- `https://www.jitslabs.org/games/chess.html`

## 🎮 How to Use the Chess Game

### For You and Your Friends:

1. **Create Accounts**
   - Go to `/games/chess.html`
   - Click "Create Account"
   - Choose username and password (min 6 characters)
   - Everyone needs their own account

2. **Play a Game**
   - **Player 1**: Click "Create Game" in the lobby
   - **Player 2**: See the game in "Available Games" and click to join
   - Both players will automatically enter the game
   - Make moves by clicking pieces and valid squares
   - Game updates in real-time!

3. **Track Progress**
   - ELO starts at 1200 for everyone
   - Win/loss/draw affects ELO (using standard chess ELO formula)
   - Check leaderboard to see rankings
   - Stats tracked: games played, won, lost, drawn

## 🎯 Chess Features

### Official Chess Rules Implemented:
- ✅ All piece movements (pawns, rooks, knights, bishops, queens, kings)
- ✅ Castling (kingside and queenside)
- ✅ En passant
- ✅ Pawn promotion (to queen)
- ✅ Check detection
- ✅ Checkmate detection
- ✅ Stalemate detection  
- ✅ Draw by insufficient material
- ✅ Draw by threefold repetition
- ✅ 50-move rule

### Game Features:
- Real-time move updates
- Move history with algebraic notation
- Visual indicators for:
  - Selected piece
  - Valid moves
  - Last move
  - King in check
- Player info display (username, ELO)
- Game status messages

## 📊 Database Schema

### Tables:
- **users**: Player accounts with ELO and statistics
- **games**: Game sessions with state and history
- **moves**: Detailed move history
- **active_sessions**: Authentication tokens

### Database ID:
`5c83f045-bcfa-4ddb-bc19-b5d62a5cd35e`

Already bound in `wrangler.toml` - no setup needed!

## 🔒 Security

- SHA-256 password hashing
- Session tokens expire after 24 hours
- Server-side move validation (chess.js on client prevents cheating)
- CORS properly configured
- SQL injection protection via prepared statements

## 🎨 UI Theme

Chess game matches your site's aesthetic:
- Dark cyberpunk theme
- Neon accents (#CDFF00, #FF6B4A, #4A9EFF)
- Space Mono font
- Smooth animations
- Responsive design

## 📝 API Endpoints

All endpoints at `/api/chess/`:

### Authentication:
- `POST /register` - Create account
- `POST /login` - Login (returns token)

### Game Management:
- `POST /create-game` - Create new game
- `POST /join-game` - Join waiting game
- `GET /list-games` - List available games
- `GET /get-game?id=X` - Get game state
- `POST /make-move` - Make a move
- `GET /leaderboard` - Get ELO rankings

## 🐛 Testing

### Test the API:

```bash
# Register
curl -X POST https://your-site.com/api/chess/register \
  -H "Content-Type: application/json" \
  -d '{"username":"player1","password":"test123"}'

# Login
curl -X POST https://your-site.com/api/chess/login \
  -H "Content-Type: application/json" \
  -d '{"username":"player1","password":"test123"}'

# List games
curl https://your-site.com/api/chess/list-games

# Leaderboard
curl https://your-site.com/api/chess/leaderboard
```

## 🎯 Play with Friends

1. **Share the link**: Send `/games/chess.html` to your friends
2. **Create accounts**: Each person makes their own account
3. **Start playing**: 
   - One person creates a game
   - Others join from the lobby
   - Play until checkmate!
4. **Watch your ELO**: Rankings update after each game

## 🎲 Other Games

### Space Invaders (`/games/shooter.html`)
- Retro space shooter
- Particle effects
- Score tracking

### 3D Cube Explorer (`/games/cube3d.html`)
- Interactive Three.js scene
- Adjustable colors, speed, lighting
- Click to spawn particles
- Drag to rotate

### Particle Sandbox (`/games/particles.html`)
- Physics simulation
- Adjustable gravity, colors
- Toggle physics on/off
- Click and drag to create particles

## 📁 Project Structure

```
jitslabs-website/
├── public/
│   ├── index.html              # Homepage
│   ├── games.html              # Games hub
│   ├── games/
│   │   ├── chess.html          # Multiplayer chess ⭐
│   │   ├── shooter.html        # Space shooter
│   │   ├── cube3d.html         # 3D demo
│   │   └── particles.html      # Particle sandbox
│   ├── 404.html
│   └── favicon.svg
├── src/
│   └── worker.js               # API + static serving
├── wrangler.toml               # Config with D1 binding
├── schema.sql                  # Database schema (already applied)
└── package.json

```

## 🔄 Updates & Maintenance

### View Database:
```bash
# List users
wrangler d1 execute chess-game-db --command "SELECT * FROM users"

# List games  
wrangler d1 execute chess-game-db --command "SELECT * FROM games"

# Check leaderboard
wrangler d1 execute chess-game-db --command "SELECT username, elo_rating FROM users ORDER BY elo_rating DESC LIMIT 10"
```

### Deploy Updates:
```bash
wrangler deploy
```

Changes are live in ~30 seconds globally!

## 🎉 You're All Set!

Everything is ready to go:
- ✅ Database initialized
- ✅ API configured  
- ✅ Chess game complete
- ✅ All other games working
- ✅ Beautiful UI
- ✅ ELO system ready

Just run `wrangler deploy` and start playing with your friends!

## 🤝 Inviting Friends

Share this with your friends:

> "Hey! I set up a multiplayer chess site at www.jitslabs.org/games/chess.html
> 
> Create an account and let's play! It has ELO rankings and everything. 
> Your ELO starts at 1200 and changes based on wins/losses."

## 💡 Tips

- **Create a game** and share the link - friends can join from lobby
- **Check the leaderboard** to see who's dominating
- **Games persist** - you can come back to them later
- **Each account is separate** - everyone tracks their own ELO
- **Have fun!** 🎮

---

Built with ☕ and deployed on Cloudflare Workers + D1
