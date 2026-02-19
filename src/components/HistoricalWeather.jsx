import { useState, useEffect } from 'react'
import { getHistoricalWeather } from '../api/weatherstack'

function formatDate(str) {
  if (!str) return ''
  const d = new Date(str)
  return d.toISOString().slice(0, 10)
}

export default function HistoricalWeather({ query, locationLabel }) {
  const [date, setDate] = useState(formatDate(new Date()))
  const [data, setData] = useState(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState(null)

  useEffect(() => {
    if (!query || !date) {
      setData(null)
      setError(null)
      return
    }
    let cancelled = false
    setLoading(true)
    setError(null)
    getHistoricalWeather(query, date)
      .then((res) => {
        if (!cancelled) {
          setData(res)
          setError(null)
        }
      })
      .catch((err) => {
        if (!cancelled) {
          setError(err.message)
          setData(null)
        }
      })
      .finally(() => {
        if (!cancelled) setLoading(false)
      })
    return () => { cancelled = true }
  }, [query, date])

  if (!query) {
    return (
      <div className="glass card empty-state">
        <p className="text-secondary">Search for a city or place to view historical weather.</p>
      </div>
    )
  }

  return (
    <div className="historical-weather">
      <div className="glass card" style={{ marginBottom: '1rem' }}>
        <label className="section-title" htmlFor="hist-date">Historical date</label>
        <input
          id="hist-date"
          type="date"
          className="input"
          value={date}
          max={formatDate(new Date())}
          onChange={(e) => setDate(e.target.value)}
        />
      </div>
      {error && (
        <div className="glass card">
          <p className="error-msg">{error}</p>
        </div>
      )}
      {loading && (
        <div className="glass card loading">
          <p className="text-secondary">Loading historical weather…</p>
        </div>
      )}
      {data?.historical && (() => {
        const hist = data.historical[date] || data.historical[Object.keys(data.historical)[0]] || {}
        return (
          <div className="glass card current-hero">
            <h2 className="current-location">{locationLabel || query}</h2>
            <p className="current-obstime">{date}</p>
            <div className="current-main">
              <span className="current-temp">{hist.tempmax ?? hist.avgtemp ?? hist.temperature ?? '—'}°</span>
              <span className="current-desc">{hist.condition?.description ?? '—'}</span>
            </div>
            <div className="current-meta">
              {hist.tempmin != null && <span>Min {hist.tempmin}°</span>}
              {hist.tempmax != null && <span>Max {hist.tempmax}°</span>}
              {hist.avgtemp != null && <span>Avg {hist.avgtemp}°</span>}
            </div>
          </div>
        )
      })()}
    </div>
  )
}
