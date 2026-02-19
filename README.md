# Weather Forecast

A React weather app with a **glassmorphic** UI, powered by the [Weatherstack API](https://docs.apilayer.com/weatherstack/docs/api-documentation).

## Features

- **Current weather** – Real-time conditions for any city or place
- **Search & location autocomplete** – Find locations quickly
- **Historical weather** – Pick a date to see past conditions (Standard+ plan)
- **Weather forecast** – Multi-day outlook (Professional+ plan)
- **Marine weather** – Sea conditions by coordinates (Standard+ plan)

## Setup

1. **Install dependencies**
   ```bash
   npm install
   ```

2. **API key**  
   Your key is already in `.env`. For a fresh clone, copy `.env.example` to `.env` and set:
   ```env
   VITE_WEATHERSTACK_ACCESS_KEY=your_key_here
   ```

3. **Run the app**
   ```bash
   npm run dev
   ```
   Open the URL shown (e.g. http://localhost:5173).

4. **Build for production**
   ```bash
   npm run build
   npm run preview
   ```

## Push to GitHub

**Option 1: Use PowerShell script (Recommended)**
```powershell
.\push-to-github.ps1
```

**Option 2: Use batch script**
```cmd
push-to-github.bat
```

**Option 3: Manual commands**
```bash
git init
git remote add origin https://github.com/ManjunathPawar/weather-app.git
git add .
git commit -m "Initial commit: Weather Forecast app"
git branch -M main
git push -u origin main
```

**Note:** If prompted for credentials, use a [GitHub Personal Access Token](https://github.com/settings/tokens) instead of your password.

## Tech stack

- **React 18** + **Vite**
- **React Router** for navigation
- **Weatherstack** for current, historical, forecast, locations, and marine endpoints
- **CSS** with glassmorphism (backdrop blur, semi-transparent panels)

## Plan notes

- **Free**: current weather only.
- **Standard+**: historical, marine, location autocomplete.
- **Professional+**: forecast (up to 14 days).

If an endpoint isn’t on your plan, the app will show the API error message.
