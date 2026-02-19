import { useState, useEffect } from 'react'
import { getCurrentWeather } from '../api/weatherstack'

function formatTime(str) {
  if (!str) return '—'
  return new Date(str).toLocaleTimeString([], { hour: '2-digit', minute: '2-digit' })
}

export default function CurrentWeather({ query, locationLabel }) {
  const [data, setData] = useState(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  useEffect(() => {
    if (!query) {
      setData(null)
      setError(null)
      return
    }
    let cancelled = false
    setLoading(true)
    setError(null)
    getCurrentWeather(query)
      .then((res) => {
        if (!cancelled) {
          setData(res)
          setError(null)
        }
      })
      .catch((err) => {
        if (!cancelled) {
          console.error('Weather API error:', err)
          setError(err.message || 'Failed to load weather data')
          setData(null)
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
        <p className="text-secondary">Search for a city or place above to see current weather.</p>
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

  if (loading || !data) {
    return (
      <div className="glass card loading">
        <p className="text-secondary">Loading current weather…</p>
      </div>
    )
  }

  const loc = data.location || {}
  const current = data.current || {}
  const obsTime = current.observation_time

  return (
    <div className="current-weather">
      <div className="glass card current-hero">
        <h2 className="current-location">
          {locationLabel || loc.name || loc.region || query}
        </h2>
        {obsTime && (
          <p className="current-obstime">Observed at {formatTime(obsTime)}</p>
        )}
        <div className="current-main">
          <span className="current-temp">{current.temperature}°</span>
          <span className="current-desc">{current.weather_descriptions?.[0] || '—'}</span>
        </div>
        <div className="current-meta">
          <span>Feels like {current.feelslike}°</span>
          <span>Humidity {current.humidity}%</span>
          <span>Wind {current.wind_speed} km/h {current.wind_dir || ''}</span>
        </div>
      </div>
      <div className="cards">
        <div className="glass card">
          <p className="section-title">Pressure</p>
          <p className="current-value">{current.pressure} mb</p>
        </div>
        <div className="glass card">
          <p className="section-title">Visibility</p>
          <p className="current-value">{current.visibility} km</p>
        </div>
        <div className="glass card">
          <p className="section-title">UV Index</p>
          <p className="current-value">{current.uv_index ?? '—'}</p>
        </div>
      </div>
    </div>
  )
}
