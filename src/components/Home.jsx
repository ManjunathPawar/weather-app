import CurrentWeather from './CurrentWeather'

export default function Home({ query, locationLabel }) {
  return (
    <section className="view-current">
      <CurrentWeather query={query} locationLabel={locationLabel} />
    </section>
  )
}
