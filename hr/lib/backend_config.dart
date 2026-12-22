// Stego's own Supabase project (NOT Amin Studio's — each company keeps its
// staff and payroll data in a separate database).
//
// Leave both empty to run on-device only (demo / single-phone mode). To go
// live, create a Supabase project, run supabase/deploy.sh against it and paste
// its URL and publishable key here. Both values are public by design: the
// publishable key only allows what Row Level Security permits, and every
// table is protected (see supabase/migrations).
const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const supabasePublishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');

bool get backendConfigured => supabaseUrl.isNotEmpty && supabasePublishableKey.isNotEmpty;
