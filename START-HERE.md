# WeatherGPT – How to run (VS Code)

## Before the demo (do this at home, with internet)
1. Install **Node.js LTS** from https://nodejs.org (skip if `node -v` already works).
2. Open VS Code → **File → Open Folder** → select this `WeatherGPT` folder.
3. Open the terminal (**Ctrl + `**) and run once:
   ```
   npm run install:all
   ```
   (or double-click `RUN-WINDOWS.bat`, it does everything)
4. Open `server/.env` and replace `PASTE_YOUR_GEMINI_KEY_HERE` with a free key from
   https://aistudio.google.com/app/apikey  (takes 1 minute).

## To run (also in front of your sir)
In the VS Code terminal:
```
npm run dev
```
Then open **http://localhost:5173** in the browser.
(Backend health check: http://localhost:5001/health)

Shortcut: Ctrl+Shift+P → "Tasks: Run Task" → "2. Run WeatherGPT".

## Notes
- MongoDB is NOT required; without it the app uses in-memory login (Register a new account each time you restart).
- AI chat uses the author's hosted service (weathergpt2-0.onrender.com). It sleeps when idle, so open the chat once
  ~5 minutes before your demo to wake it up.
- Needs internet during the demo (weather + AI APIs).
- If port 5001 or 5173 is busy, close other apps using it.
- Optional: the Python ML service in `ML-model/` is NOT needed to run the demo.

## Project structure (for explaining to sir)
- `client/`  – React + Vite frontend (chat, maps, charts, 22 languages, voice)
- `server/`  – Node.js + Express API, Socket.io alerts, Gemini + weather APIs
- `ML-model/` – Python FastAPI AI/ML risk engine (hosted online by the author)
- `README.md`, `ARCHITECTURE.md` – full project documentation
