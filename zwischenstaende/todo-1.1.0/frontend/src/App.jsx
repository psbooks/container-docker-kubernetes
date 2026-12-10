import { useEffect, useState } from 'react'

// Alle Aufrufe gehen an relative Pfade: Same-Origin, keine API-Adresse im Frontend (Kapitel 10.6).
async function api(pfad, optionen = {}) {
  const antwort = await fetch(`/api${pfad}`, {
    headers: { 'Content-Type': 'application/json' },
    ...optionen,
  })
  if (!antwort.ok) throw new Error(`${antwort.status} ${antwort.statusText}`)
  return antwort.status === 204 ? null : antwort.json()
}

export default function App() {
  const [aufgaben, setAufgaben] = useState([])
  const [titel, setTitel] = useState('')
  const [faellig, setFaellig] = useState('')   // seit 1.1.0
  const [fehler, setFehler] = useState(null)
  const [info, setInfo] = useState(null)

  const laden = () => api('/aufgaben').then(setAufgaben).then(() => setFehler(null)).catch(e => setFehler(e.message))

  useEffect(() => {
    laden()
    api('/info').then(setInfo).catch(() => {})
  }, [])

  async function anlegen(e) {
    e.preventDefault()
    if (!titel.trim()) return
    try {
      await api('/aufgaben', { method: 'POST', body: JSON.stringify({ titel, faelligAm: faellig || null }) })
      setTitel('')
      setFaellig('')
      laden()
    } catch (err) { setFehler(err.message) }
  }

  async function umschalten(a) {
    try {
      await api(`/aufgaben/${a.id}/erledigt`, { method: 'PUT', body: JSON.stringify({ erledigt: !a.erledigt }) })
      laden()
    } catch (err) { setFehler(err.message) }
  }

  async function loeschen(a) {
    try {
      await api(`/aufgaben/${a.id}`, { method: 'DELETE' })
      laden()
    } catch (err) { setFehler(err.message) }
  }

  const offen = aufgaben.filter(a => !a.erledigt).length
  const heute = new Date().toISOString().slice(0, 10)
  // Datum als TT.MM.JJJJ anzeigen, ohne Zeitzonen-Umrechnung (Rückbezug 1.1)
  const datum = d => d.split('-').reverse().join('.')

  return (
    <main>
      <h1>To-do</h1>
      <form onSubmit={anlegen}>
        <input value={titel} onChange={e => setTitel(e.target.value)} placeholder="Neue Aufgabe" maxLength={200} aria-label="Neue Aufgabe" />
        <input type="date" className="datum" value={faellig} onChange={e => setFaellig(e.target.value)} aria-label="Fällig am" />
        <button type="submit">Hinzufügen</button>
      </form>
      {fehler && <p className="fehler" role="alert">Fehler: {fehler}</p>}
      <ul>
        {aufgaben.map(a => (
          <li key={a.id} className={a.erledigt ? 'erledigt' : ''}>
            <label>
              <input type="checkbox" checked={a.erledigt} onChange={() => umschalten(a)} />
              <span>{a.titel}</span>
              {a.faelligAm && (
                <small className={!a.erledigt && a.faelligAm < heute ? 'faellig ueberfaellig' : 'faellig'}>
                  fällig {datum(a.faelligAm)}
                </small>
              )}
            </label>
            <button className="loeschen" onClick={() => loeschen(a)} aria-label={`${a.titel} löschen`}>×</button>
          </li>
        ))}
      </ul>
      <footer>
        {aufgaben.length === 0 ? 'Keine Aufgaben' : `${offen} von ${aufgaben.length} offen`}
        {info && <span> · API {info.version} auf {info.rechner}</span>}
      </footer>
    </main>
  )
}
