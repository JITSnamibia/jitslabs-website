-- Chess Game Database Schema

-- Users table with authentication and ELO tracking
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    username TEXT UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    elo_rating INTEGER DEFAULT 1200,
    games_played INTEGER DEFAULT 0,
    games_won INTEGER DEFAULT 0,
    games_lost INTEGER DEFAULT 0,
    games_drawn INTEGER DEFAULT 0,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    last_active DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- Game sessions table
CREATE TABLE IF NOT EXISTS games (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    white_player_id INTEGER NOT NULL,
    black_player_id INTEGER,
    game_state TEXT NOT NULL, -- JSON representation of board state
    current_turn TEXT DEFAULT 'white',
    status TEXT DEFAULT 'waiting', -- waiting, active, completed, abandoned
    winner TEXT, -- white, black, draw, null
    move_history TEXT, -- JSON array of moves
    time_control INTEGER DEFAULT 600, -- seconds per player
    white_time_remaining INTEGER DEFAULT 600,
    black_time_remaining INTEGER DEFAULT 600,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    started_at DATETIME,
    completed_at DATETIME,
    FOREIGN KEY (white_player_id) REFERENCES users(id),
    FOREIGN KEY (black_player_id) REFERENCES users(id)
);

-- Game moves table for detailed history
CREATE TABLE IF NOT EXISTS moves (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    game_id INTEGER NOT NULL,
    move_number INTEGER NOT NULL,
    player TEXT NOT NULL, -- white or black
    move_notation TEXT NOT NULL, -- algebraic notation
    from_square TEXT NOT NULL,
    to_square TEXT NOT NULL,
    piece TEXT NOT NULL,
    captured_piece TEXT,
    is_check BOOLEAN DEFAULT 0,
    is_checkmate BOOLEAN DEFAULT 0,
    is_castling BOOLEAN DEFAULT 0,
    is_en_passant BOOLEAN DEFAULT 0,
    promotion_piece TEXT,
    timestamp DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (game_id) REFERENCES games(id)
);

-- Active sessions for real-time matchmaking
CREATE TABLE IF NOT EXISTS active_sessions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    session_token TEXT UNIQUE NOT NULL,
    expires_at DATETIME NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_users_username ON users(username);
CREATE INDEX IF NOT EXISTS idx_games_status ON games(status);
CREATE INDEX IF NOT EXISTS idx_games_players ON games(white_player_id, black_player_id);
CREATE INDEX IF NOT EXISTS idx_moves_game ON moves(game_id);
CREATE INDEX IF NOT EXISTS idx_sessions_token ON active_sessions(session_token);
CREATE INDEX IF NOT EXISTS idx_sessions_expires ON active_sessions(expires_at);
