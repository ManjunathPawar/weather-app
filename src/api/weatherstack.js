/**
 * Weatherstack API client
 * Base URL: https://api.weatherstack.com
 * Docs: https://docs.apilayer.com/weatherstack/docs/api-documentation
 */

const BASE_URL = 'https://api.weatherstack.com'
const ACCESS_KEY = import.meta.env.VITE_WEATHERSTACK_ACCESS_KEY

// Debug: Log API key status (remove in production)
if (import.meta.env.DEV) {
  console.log('API Key loaded:', ACCESS_KEY ? 'Yes' : 'No')
}

function buildParams(params = {}) {
  const search = new URLSearchParams()
  search.set('access_key', ACCESS_KEY)
  for (const [key, value] of Object.entries(params)) {
    if (value !== undefined && value !== null && value !== '') {
      search.set(key, String(value))
    }
  }
  return search.toString()
}

async function request(endpoint, params = {}) {
  const url = `${BASE_URL}${endpoint}?${buildParams(params)}`
  
  if (!ACCESS_KEY) {
    throw new Error('API key not found. Please check your .env file.')
  }
  
  if (import.meta.env.DEV) {
    console.log('API Request:', endpoint, params)
  }
  
  try {
    const res = await fetch(url, {
      method: 'GET',
      mode: 'cors',
    })
    
    const text = await res.text()
    let data
    try {
      data = JSON.parse(text)
    } catch {
      data = {}
    }

    if (!res.ok) {
      const msg = data?.error?.info || data?.error?.type || `HTTP ${res.status}: ${res.statusText}`
      console.error('API Error Response:', text)
      const err = new Error(msg)
      err.code = data?.error?.code
      throw err
    }
    
    if (import.meta.env.DEV) {
      console.log('API Response:', data)
    }
    
    if (data.error) {
      const err = new Error(data.error.info || data.error.type || 'API Error')
      err.code = data.error.code
      throw err
    }
    
    return data
  } catch (err) {
    console.error('API Request Failed:', err)
    if (err.message.includes('Failed to fetch') || err.message.includes('CORS') || err.name === 'TypeError') {
      throw new Error('Network error. Check browser console (F12) for details. The API might require HTTPS or have CORS restrictions.')
    }
    throw err
  }
}

/** Real-time weather for a location (Free+) */
export function getCurrentWeather(query, options = {}) {
  const q = typeof query === 'string' ? query.trim() : `${query.lat},${query.lon}`
  if (!q) throw new Error('Location is required')
  const params = { query: q, units: options.units || 'm' }
  const lang = options.language && /^[a-z]{2}$/i.test(options.language) ? options.language : null
  if (lang) params.language = lang
  return request('/current', params)
}

/** Historical weather for a date or range (Standard+) */
export function getHistoricalWeather(query, date, options = {}) {
  const params = {
    query: typeof query === 'string' ? query : `${query.lat},${query.lon}`,
    historical_date: date,
    units: options.units || 'm',
  }
  const lang = options.language && /^[a-z]{2}$/i.test(options.language) ? options.language : null
  if (lang) params.language = lang
  return request('/historical', params)
}

/** Multi-day forecast up to 14 days (Professional+) */
export function getForecast(query, options = {}) {
  const params = {
    query: typeof query === 'string' ? query : `${query.lat},${query.lon}`,
    forecast_days: options.forecast_days ?? 7,
    units: options.units || 'm',
  }
  const lang = options.language && /^[a-z]{2}$/i.test(options.language) ? options.language : null
  if (lang) params.language = lang
  return request('/forecast', params)
}

/** Location autocomplete – cities, regions, IP, zip (Standard+) */
export function getLocations(query, options = {}) {
  const q = typeof query === 'string' ? query.trim() : ''
  if (!q) return Promise.resolve({ results: [] })
  return request('/locations', {
    query: q,
    limit: options.limit ?? 10,
  })
}

/** Marine weather by coordinates (Standard+) */
export function getMarineWeather(lat, lon, options = {}) {
  return request('/marine', {
    query: `${lat},${lon}`,
    units: options.units || 'm',
  })
}

export default {
  getCurrentWeather,
  getHistoricalWeather,
  getForecast,
  getLocations,
  getMarineWeather,
}
