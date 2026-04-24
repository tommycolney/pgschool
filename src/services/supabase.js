import { createClient } from '@supabase/supabase-js'

const url = import.meta.env.VITE_SUPABASE_URL
const key = import.meta.env.VITE_SUPABASE_ANON_KEY

/**
 * Reusable Supabase client. Fails fast in dev if env vars are missing.
 */
export const supabase = createClient(
  url ?? '',
  key ?? '',
  {
    auth: {
      persistSession: true,
      autoRefreshToken: true,
      detectSessionInUrl: true,
    },
  }
)

if (import.meta.env.DEV && (!url || !key)) {
  console.warn(
    '[pg-portal] Set VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY in .env (see .env.example)'
  )
}
