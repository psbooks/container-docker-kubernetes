import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// Entwicklungsserver (Kapitel 11.1): leitet /api wie Nginx an die API weiter.
// Ziel per Umgebungsvariable API_ZIEL, Standard: der Compose-Service "api".
export default defineConfig({
  plugins: [react()],
  server: {
    host: '0.0.0.0',
    port: 5173,
    proxy: { '/api': process.env.API_ZIEL ?? 'http://api:8080' },
  },
})
