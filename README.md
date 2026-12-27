# Nytherix Staff Portal

Arabic RTL staff-application website with a Supabase-backed application form and admin dashboard.

## Current status
- Frontend and form/dashboard UI are committed.
- Database schema and access-control policies are in `supabase/schema.sql`.
- The website will not accept/store applications until Supabase is configured.
- WhatsApp notifications are **not enabled yet**. They require a Meta WhatsApp Business Cloud API setup and a server-side secret; never put access tokens in browser code or commit them to GitHub.

## Setup
1. Create a Supabase project.
2. Open the SQL Editor and run the contents of `supabase/schema.sql`.
3. In Authentication, create your admin user with an email and password.
4. Copy that user's UUID and run the final INSERT example in the SQL file, replacing the placeholder with the UUID and keeping role as `admin`.
5. In `index.html`, replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` with the project's Project URL and anon/public key. The anon key is intended for browser use; never use the service_role key here.
6. Publish the repository with GitHub Pages (Settings → Pages → Deploy from a branch → main → /(root)).

## WhatsApp notification setup (next phase)
To send a WhatsApp alert whenever an application is inserted, configure Meta WhatsApp Business Cloud API and deploy a Supabase Edge Function triggered by a database webhook. Store the Meta access token and recipient phone number as server-side secrets only. A WhatsApp-approved template may be required depending on the conversation window and message type.

## Privacy
Applicant phone numbers and answers are personal information. Keep the repository private if it contains no public applicant data, restrict admin access, and publish a short privacy notice before collecting applications. Never store submitted applications in GitHub Issues or source files.
