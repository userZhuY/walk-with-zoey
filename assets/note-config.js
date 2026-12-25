// Supabase connection for the "leave a note" wall.
// The anon/public key is designed to be shipped to browsers: row level security
// on public.notes only allows SELECT + INSERT (see supabase/schema.sql).
window.ZOEY_NOTE_DB = {
  url: 'https://zbfvfoavkenvdxarpmsm.supabase.co',
  anonKey: 'sb_publishable_tWpN8tAN2Zh6eZCaHJTx3A_iYNP64-D'
};
