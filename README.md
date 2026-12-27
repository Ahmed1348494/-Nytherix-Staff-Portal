# Nytherix Staff Portal

A two-part Arabic RTL staff recruitment system:
- `index.html`: public application website.
- `admin-app.html`: private admin app/dashboard intended to be wrapped by an HTML-to-app builder.
- `supabase/schema.sql`: shared database and row-level access policies.

## Connect both parts to the same database
1. Create a Supabase project.
2. Run all SQL from `supabase/schema.sql` in Supabase SQL Editor.
3. Create your administrator account in Supabase Authentication.
4. Copy the admin user's UUID and run the INSERT example at the bottom of `supabase/schema.sql` to give that account the `admin` role.
5. In BOTH `index.html` and `admin-app.html`, replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` with the same Supabase Project URL and anon/public key.
   - Never put the Supabase service_role key in either HTML file.
6. Publish the repository with GitHub Pages: Settings → Pages → Deploy from a branch → main → /(root). Your public form will be at the Pages URL.
7. For the app builder, use the raw HTML content from `admin-app.html` as the app's HTML. Enable internet access and JavaScript/modules in its WebView if those settings are available. The app and site use the same Supabase database.

## Notifications
- The admin app supports device/browser notifications while it is open and permission has been granted. Realtime updates are used when supported, with a 30-second refresh fallback.
- WhatsApp notifications are a separate next step requiring Meta WhatsApp Business Cloud API and a server-side function. No WhatsApp credentials belong in HTML or GitHub.

## Privacy and security
- Keep the repository private if possible; the public form page itself can be deployed publicly.
- Applications are stored in Supabase, not in GitHub.
- Restrict admin access through the `profiles.role = 'admin'` policy.
- Applicant phone numbers and answers are personal data. Collect only what you need and explain how you use it.
