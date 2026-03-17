# 🎮 XO — Full-Stack Tic-Tac-Toe

A complete web game with Auth, Multiplayer, Leaderboard, and 5 themes.

## 📁 Files
```
xo-game/
├── index.html        ← Login / Sign Up page
├── game.html         ← Main game (AI + Multiplayer)
├── leaderboard.html  ← Global leaderboard
├── supabase.js       ← Supabase client (YOU MUST EDIT THIS)
├── schema.sql        ← Run this in Supabase SQL Editor once
└── README.md
```

---

## ⚙️ STEP 1 — Set up Supabase (free, takes 3 minutes)

1. Go to https://supabase.com and create a free account
2. Click **New Project**, give it a name (e.g. "xo-game"), set a password, pick a region
3. Wait ~1 minute for the project to be ready

### Run the database schema
4. In your Supabase dashboard → click **SQL Editor** → **New Query**
5. Open `schema.sql` from this folder, copy ALL of it, paste it in, click **Run**
6. You should see "Success. No rows returned"

### Get your API keys
7. Go to **Project Settings** (gear icon) → **API**
8. Copy:
   - **Project URL** (looks like `https://abcdefgh.supabase.co`)
   - **anon public** key (long string starting with `eyJ...`)

### Edit supabase.js
9. Open `supabase.js` and replace:
```js
const SUPABASE_URL = 'https://YOUR_PROJECT_ID.supabase.co';
const SUPABASE_ANON_KEY = 'YOUR_ANON_PUBLIC_KEY';
```

---

## 💻 STEP 2 — Run locally

**Option A — VS Code Live Server (recommended)**
1. Install VS Code: https://code.visualstudio.com
2. Install the "Live Server" extension
3. Open the `xo-game` folder in VS Code
4. Right-click `index.html` → **Open with Live Server**
5. Opens at http://127.0.0.1:5500

**Option B — Python (if you have Python installed)**
```bash
cd xo-game
python -m http.server 8080
# Open http://localhost:8080
```

**⚠️ Important:** You MUST use a local server (not just double-click).
The ES module imports (`import ... from './supabase.js'`) don't work 
when opening HTML files directly as `file://` URLs.

---

## 🚀 STEP 3 — Deploy to Vercel (free, permanent URL)

1. Go to https://vercel.com and sign up (free)
2. Click **Add New → Project**
3. Choose **"Browse"** and select your entire `xo-game` folder
   - OR drag and drop the folder
4. Vercel auto-detects it as a static site
5. Click **Deploy**
6. In ~30 seconds you get a URL like `https://xo-game-xyz.vercel.app`

### Update Supabase CORS for your Vercel URL
7. In Supabase → **Authentication** → **URL Configuration**
8. Add your Vercel URL to **Allowed origins** (e.g. `https://xo-game-xyz.vercel.app`)

---

## 🎮 Features

- ✅ Email/password auth (sign up, log in, log out)
- ✅ Play vs AI — Minimax algorithm (unbeatable)
- ✅ Online multiplayer — random matchmaking via Supabase Realtime
- ✅ Global leaderboard — sorted by wins, win rate, or games played
- ✅ Score persistence — wins/losses/draws saved to database
- ✅ 5 themes — Playful, Christmas, Winter, Retro, Candy
- ✅ Animated particle backgrounds per theme
- ✅ Confetti on win
- ✅ Responsive — works on mobile

---

## 🛠️ Tech Stack

| Layer | Technology |
|-------|-----------|
| Frontend | Vanilla HTML + CSS + JS (no framework) |
| Auth | Supabase Auth |
| Database | Supabase (PostgreSQL) |
| Realtime | Supabase Realtime (WebSockets) |
| Hosting | Vercel (static) |
| Cost | 100% free tier |
