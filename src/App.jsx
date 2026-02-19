import { useState } from 'react'
import { Routes, Route, NavLink } from 'react-router-dom'
import SearchBar from './components/SearchBar'
import CurrentWeather from './components/CurrentWeather'
import HistoricalWeather from './components/HistoricalWeather'
import Forecast from './components/Forecast'
import Marine from './components/Marine'
import Home from './components/Home'

function App() {
  const [query, setQuery] = useState('')
  const [locationLabel, setLocationLabel] = useState('')

  const handleSelectLocation = (q, label) => {
    setQuery(q)
    setLocationLabel(label || q)
  }

  const navClass = ({ isActive }) =>
    `nav-link ${isActive ? 'nav-link-active' : ''}`

  return (
    <div className="app">
      <header className="app-header glass glass-strong">
        <div className="header-inner">
          <h1 className="logo">Weather Forecast</h1>
          <SearchBar onSelectLocation={handleSelectLocation} />
          <nav className="main-nav">
            <NavLink to="/" className={navClass} end>Current</NavLink>
            <NavLink to="/forecast" className={navClass}>Forecast</NavLink>
            <NavLink to="/historical" className={navClass}>Historical</NavLink>
            <NavLink to="/marine" className={navClass}>Marine</NavLink>
          </nav>
        </div>
      </header>

      <main className="app-main">
        <Routes>
          <Route path="/" element={<Home query={query} locationLabel={locationLabel} />} />
          <Route path="/forecast" element={<Forecast query={query} locationLabel={locationLabel} />} />
          <Route path="/historical" element={<HistoricalWeather query={query} locationLabel={locationLabel} />} />
          <Route path="/marine" element={<Marine query={query} locationLabel={locationLabel} />} />
        </Routes>
      </main>
    </div>
  )
}

export default App
