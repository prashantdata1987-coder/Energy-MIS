ENERGY MIS - QUICK SETUP (FREE-TIER STARTER)

Included:
- index.html: responsive website for mobile and laptop
- supabase-setup.sql: database tables, private storage bucket and access policies

IMPORTANT
This is a starter website. Cross-device data/file syncing requires a Supabase project.
The free plan has storage, bandwidth and usage limits and can change. Keep backups.

SETUP
1. Create a free account/project at https://supabase.com
2. In Supabase > SQL Editor, paste and run supabase-setup.sql.
3. In Supabase > Authentication > Providers / Settings, enable Email login.
4. In Supabase > Authentication > Users, create your one admin user.
   Disable public sign-ups so nobody else can register.
5. In Supabase > Project Settings > API, copy Project URL and anon/public key.
6. Open index.html and enter the Project URL and anon/public key in the setup screen.
   The values are saved in that browser. For another device, enter the same two values.
7. Sign in using the admin email/password created in step 4.

HOSTING
- Publish index.html using GitHub Pages (free for public repositories).
- Do not put a Supabase service_role key in this website. Use only anon/public key.
- Keep the repository public only if you are comfortable with the HTML source being public.

CURRENT FUNCTIONS
- Five configured plants
- Manual monthly Solar/OA/Other saving amounts
- Production, consumed energy, Solar and OA units
- Automatic kWh/ton calculation
- Month-wise energy and saving charts
- Plant/year/month document archive and upload
- CSV export of energy records
- Private file storage with authenticated access

LIMITATIONS / NEXT IMPROVEMENTS
- No automated reading of bill PDFs/Excel yet; values are entered manually.
- CSV export is provided; polished PDF report, audit log, user roles and bulk import can be added later.
- File upload limit in this starter is 25 MB per file.
- The browser stores the Supabase URL/key locally; configure it once per browser/device.
