import { useState, useEffect } from 'react'
import { getForecast } from '../api/weatherstack'

export default function Forecast({ query, locationLabel }) {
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
    getForecast(query, { forecast_days: 7 })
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
  }, [query])

  if (!query) {
    return (
      <div className="glass card empty-state">
        <p className="text-secondary">Search for a city or place to see the forecast.</p>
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
        <p className="text-secondary">Loading forecast…</p>
      </div>
    )
  }

  const forecast = data.forecast || {}
  const days = Object.entries(forecast)
    .sort(([a], [b]) => a.localeCompare(b))
    .slice(0, 14)

  if (days.length === 0) {
    return (
      <div className="glass card">
        <h2 className="current-location">{locationLabel || data.location?.name || query}</h2>
        <p className="text-secondary">No forecast data available for this plan.</p>
      </div>
    )
  }

  return (
    <div className="forecast-view">
      <div className="glass card" style={{ marginBottom: '1rem' }}>
        <h2 className="current-location">{locationLabel || data.location?.name || query}</h2>
      </div>
      <div className="cards forecast-cards">
        {days.map(([date, day]) => (
          <div key={date} className="glass card forecast-day">
            <p className="section-title">{date}</p>
            <p className="current-temp small">{day.maxtemp ?? day.tempmax ?? '—'}° / {day.mintemp ?? day.tempmin ?? '—'}°</p>
            <p className="current-desc small">{day.condition?.description ?? day.weather_descriptions?.[0] ?? '—'}</p>
          </div>
        ))}
      </div>
    </div>
  )
}
