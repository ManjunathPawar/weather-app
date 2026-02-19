import { useState, useEffect } from 'react'
import { getCurrentWeather, getMarineWeather } from '../api/weatherstack'

function parseCoords(q) {
  if (!q) return null
  const parts = String(q).split(',').map((s) => s.trim())
  const lat = parseFloat(parts[0])
  const lon = parseFloat(parts[1])
  if (Number.isFinite(lat) && Number.isFinite(lon)) return { lat, lon }
  return null
}

export default function Marine({ query, locationLabel }) {
  const [coords, setCoords] = useState(null)
  const [marineData, setMarineData] = useState(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  useEffect(() => {
    const fromInput = parseCoords(query)
    if (fromInput) {
      setCoords(fromInput)
      let cancelled = false
      setLoading(true)
      setError(null)
      getMarineWeather(fromInput.lat, fromInput.lon)
        .then((res) => {
          if (!cancelled) setMarineData(res)
        })
        .catch((err) => {
          if (!cancelled) setError(err.message)
        })
        .finally(() => {
          if (!cancelled) setLoading(false)
        })
      return () => { cancelled = true }
    }
    if (!query) {
      setCoords(null)
      setMarineData(null)
      setError(null)
      return
    }
    let cancelled = false
    setLoading(true)
    setError(null)
    getCurrentWeather(query)
      .then((res) => {
        const loc = res.location || {}
        const lat = loc.lat ?? res.lat
        const lon = loc.lon ?? res.lon
        if (Number.isFinite(lat) && Number.isFinite(lon) && !cancelled) {
          setCoords({ lat, lon })
          return getMarineWeather(lat, lon)
        }
        throw new Error('Coordinates not available for this location')
      })
      .then((res) => {
        if (!cancelled) {
          setMarineData(res)
          setError(null)
        }
      })
      .catch((err) => {
        if (!cancelled) {
          setError(err.message)
          setMarineData(null)
          setCoords(null)
        }
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => { cancelled = true }
  }, [query])

  if (!query) {
    return (
      <div className="glass card empty-state">
        <p className="text-secondary">Search for a place to get coordinates, or enter latitude,longitude (e.g. 51.5,-0.1) for marine weather.</p>
      </div>
    )
  }

  if (!coords) {
    return (
      <div className="glass card">
        <p className="text-secondary">
          Marine weather uses coordinates. Search for a city first to get current weather there, or type <strong>latitude,longitude</strong> (e.g. 51.5,-0.1) in the search and press Enter.
        </p>
      </div>
    )
  }

  if (error) {
    return (
      <div className="glass card">
        <p className="error-msg">{error}</p>
      </div>
    )
  }

  if (loading || !marineData) {
    return (
      <div className="glass card loading">
        <p className="text-secondary">Loading marine weather…</p>
      </div>
    )
  }

  const marine = marineData.marine_weather || marineData
  const current = Array.isArray(marine) ? marine[0] : marine

  return (
    <div className="marine-view">
      <div className="glass card current-hero">
        <h2 className="current-location">Marine • {locationLabel || `${coords.lat}, ${coords.lon}`}</h2>
        <div className="current-meta">
          {current?.wave_height != null && <span>Wave height: {current.wave_height} m</span>}
          {current?.wave_direction != null && <span>Wave dir: {current.wave_direction}</span>}
          {current?.wind_speed != null && <span>Wind: {current.wind_speed} km/h</span>}
        </div>
      </div>
      <div className="cards">
        {[marine].flat().slice(0, 5).map((m, i) => (
          <div key={i} className="glass card">
            <p className="section-title">Marine conditions</p>
            <p className="current-value">
              {m.wave_height != null && `Wave ${m.wave_height}m `}
              {m.wind_speed != null && `Wind ${m.wind_speed} km/h`}
            </p>
          </div>
        ))}
      </div>
    </div>
  )
}
