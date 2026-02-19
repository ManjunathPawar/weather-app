import { useState, useRef, useEffect } from 'react'
import { getLocations } from '../api/weatherstack'

const DEBOUNCE_MS = 300

export default function SearchBar({ onSelectLocation }) {
  const [input, setInput] = useState('')
  const [suggestions, setSuggestions] = useState([])
  const [loading, setLoading] = useState(false)
  const [open, setOpen] = useState(false)
  const [error, setError] = useState(null)
  const debounceRef = useRef(null)
  const wrapperRef = useRef(null)

  useEffect(() => {
    function handleClickOutside(e) {
      if (wrapperRef.current && !wrapperRef.current.contains(e.target)) {
        setOpen(false)
      }
    }
    document.addEventListener('mousedown', handleClickOutside)
    return () => document.removeEventListener('mousedown', handleClickOutside)
  }, [])

  useEffect(() => {
    if (!input.trim()) {
      setSuggestions([])
      setOpen(false)
      return
    }
    if (debounceRef.current) clearTimeout(debounceRef.current)
    debounceRef.current = setTimeout(async () => {
      setLoading(true)
      setError(null)
      try {
        const data = await getLocations(input.trim(), { limit: 8 })
        const list = data.results || data.locations || data.data || []
        setSuggestions(Array.isArray(list) ? list : [])
        setOpen(true)
      } catch (err) {
        setError(err.message)
        setSuggestions([])
      } finally {
        setLoading(false)
      }
    }, DEBOUNCE_MS)
    return () => {
      if (debounceRef.current) clearTimeout(debounceRef.current)
    }
  }, [input])

  const handleSelect = (item) => {
    const name = item.name || item.region || item.label || item.query || JSON.stringify(item)
    const query = item.name || item.region || item.lat && item.lon ? `${item.lat},${item.lon}` : name
    setInput(name)
    setOpen(false)
    setSuggestions([])
    onSelectLocation(query, name)
  }

  const handleSubmit = (e) => {
    e.preventDefault()
    const q = input.trim()
    if (q) {
      setOpen(false)
      setInput(q)
      onSelectLocation(q, q)
    }
  }

  return (
    <div className="search-bar" ref={wrapperRef}>
      <form onSubmit={handleSubmit} className="search-form">
        <input
          type="search"
          className="input search-input"
          placeholder="Search city or place..."
          value={input}
          onChange={(e) => setInput(e.target.value)}
          onFocus={() => suggestions.length > 0 && setOpen(true)}
          aria-label="Search location"
          autoComplete="off"
        />
        <button type="submit" className="btn btn-primary">Search</button>
      </form>
      {error && <p className="error-msg search-error">{error}</p>}
      {open && suggestions.length > 0 && (
        <ul className="suggestions glass" role="listbox">
          {suggestions.map((item, i) => (
            <li
              key={i}
              role="option"
              className="suggestion-item"
              onClick={() => handleSelect(item)}
            >
              {item.name || item.region || item.label || item.query || 'Location'}
              {(item.region || item.country) && (
                <span className="suggestion-meta">
                  {[item.region, item.country].filter(Boolean).join(', ')}
                </span>
              )}
            </li>
          ))}
        </ul>
      )}
      {loading && open && <span className="suggestions-loading">Loading...</span>}
    </div>
  )
}
