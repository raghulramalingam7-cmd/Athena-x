# 🏆 Athena-X v13 — Sports Management Platform

A complete multi-sport management web app with **live cricket scoring**, **admin panel**, **analytics**, **scoreboard**, and **multi-sport support** (Cricket, Football, Basketball, Volleyball, Badminton, Kabaddi).

---

## 🚀 Quick Start

```bash
pip install -r requirements.txt
python app.py
# open http://localhost:5000
```

**Admin:** `/admin` · username: `admin` · password: `admin123`

---

## ✨ What's New in v13

### 📹 Lap Cam — WebRTC Live Streaming
Broadcast your laptop/phone camera live to all viewers with a cricket-broadcast-style overlay.

**How to use:**
1. Admin opens any event → click **📹 Lap Cam** button in the top bar
2. Select camera device and quality (360p / 720p / 1080p)
3. Click **▶ Start Broadcast** — copy the viewer link and share it
4. Viewers open `http://yourserver/lapcam/<event_id>` — they see the live feed with live score overlay
5. On the public event page, a **📹 Live Cam** button appears in the score widget

**Architecture:**
- WebRTC peer-to-peer (no media server needed)
- Flask acts as a lightweight signaling server (polling-based, no WebSockets required)
- Score overlay auto-refreshes from live match data every 8 seconds
- Works on LAN; for internet use, add a TURN server to `STUN` config in both templates

**New routes:**
| URL | Who | Purpose |
|---|---|---|
| `/admin/lapcam/<id>` | Admin | Broadcaster control page |
| `/lapcam/<id>` | Anyone | Viewer page |
| `/lapcam/<id>/start_stream` | Admin | Mark stream live |
| `/lapcam/<id>/stop` | Admin | Stop stream |
| `/lapcam/<id>/join` | Viewer | Get a peer ID |
| `/lapcam/<id>/offer/<peer_id>` | Admin | Push WebRTC offer |
| `/lapcam/<id>/answer` | Viewer | Post WebRTC answer |
| `/lapcam/<id>/ice_b/<peer_id>` | Admin | Broadcaster ICE |
| `/lapcam/<id>/ice_viewer` | Viewer | Viewer ICE |
| `/lapcam/<id>/poll_joins` | Admin | Poll for viewers |
| `/lapcam/<id>/get_offer` | Viewer | Poll for offer |
| `/lapcam/<id>/status` | Anyone | Stream status/viewer count |

---

## ✨ What's New in v11

### 🏏 Ball-by-Ball Cricket Updates
- Real-time commentary feed (last 8 deliveries, auto-scrolling)
- Color-coded ball dots: W=red, 4=blue, 6=purple, Wide/NB=amber, 0=grey
- Live ticker bar scrolling current match state
- Strike rate shown inline: `45(32) SR:140.6`

### 🤝 Partnership Tracking
- Live partnership runs, balls, and SR between current batsmen
- Auto-resets on wicket or new pair

### 🎯 Wagon Wheel & Analytics (4 tabs)
- **Wagon Wheel**: Canvas-drawn field with color-coded shot placement
- **Strike Rate**: Per-batsman SR table + over-by-over run rate bars
- **Economy**: Per-bowler economy bars (green ≤6, amber ≤9, red >9)
- **NRR**: Net Run Rate cards per team with live calculation

### 👑 Squad Setup
- Captain (C), Vice-Captain (VC), Wicket-Keeper (WK) selection
- Roles per player: Batsman / Bowler / All-Rounder / Keeper
- 11 main players + up to 5 substitutes

---

## 🗄️ Tech Stack
| Layer | Tech |
|-------|------|
| Backend | Python 3 + Flask |
| Database | SQLite3 (auto-created) |
| Frontend | HTML5, CSS3, Vanilla JS |
| Charts | HTML5 Canvas |

## 📁 Structure
```
athena-x-v11/
├── app.py                       ← All routes + API
├── requirements.txt
├── static/
│   ├── css/style.css            ← Global design system
│   ├── css/scoring.css          ← Cricket scoring SPA
│   ├── css/scoreboard.css       ← Public scoreboard
│   ├── js/score.js              ← Cricket scoring + analytics
│   └── js/scoreboard.js         ← Public scoreboard
└── templates/
    ├── base.html / home.html / event.html / ...
    ├── scoreboard.html           ← Public TV scoreboard
    └── admin/
        ├── cricket_scoring.html  ← 🏏 Full scoring SPA
        ├── kabaddi/football/basketball/volleyball/badminton
        └── dashboard / events / users / registrations
```

## 🔌 New API Endpoints (v11)
| Endpoint | Description |
|----------|-------------|
| `GET /api/match/<mid>/deliveries` | Ball-by-ball log for wagon wheel |
| `GET /api/match/<mid>/nrr` | Net Run Rate calculation |
| `GET /api/match/<mid>/overs` | Over-by-over run totals |
