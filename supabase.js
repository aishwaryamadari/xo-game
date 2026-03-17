// ── SUPABASE CONFIG ──
// Replace these with your actual values from supabase.com → Project Settings → API
const SUPABASE_URL = 'https://luytrzduunwfsxcqrvmg.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Imx1eXRyemR1dW53ZnN4Y3Fydm1nIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzM3NjE4NzcsImV4cCI6MjA4OTMzNzg3N30.-0XhS3t2A3bWq51y2AcUm7bEGwUKaU4w-7C4E4soBFE';

import { createClient } from 'https://cdn.jsdelivr.net/npm/@supabase/supabase-js/+esm';
export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
