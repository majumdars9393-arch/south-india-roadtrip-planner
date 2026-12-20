# Coast & Temples — South India Road Trip Planner

An open-source, static web app for planning the 23–27 December 2026 Bengaluru → Rameswaram → Kanyakumari → Azhimala → Kovalam → Bengaluru family road trip.

## Features
- Day-by-day itinerary and route map link
- Hotel / villa shortlist with quotes and notes
- Shared discussion topics, comments and simple voting
- Expense tracker
- Collaborative checklist
- Local browser mode, plus optional Supabase real-time shared workspace

## Run locally
Open `index.html` in a browser. Local mode saves data in that browser only.

## Publish free with GitHub Pages
1. Create a public GitHub repository (for example `south-india-roadtrip-planner`).
2. Upload `index.html`, `supabase-schema.sql`, `README.md`, and `LICENSE`.
3. In GitHub: **Settings → Pages → Build and deployment → Deploy from a branch**.
4. Select `main` and `/ (root)`, then Save.
5. Wait for GitHub Pages to publish the URL.

## Enable collaboration with Supabase
1. Create a Supabase project.
2. Open **SQL Editor**, paste and run `supabase-schema.sql`.
3. In **Project Settings → API**, copy the Project URL and the anon / publishable key.
4. Open your deployed app → **Collaboration setup** → enter URL and anon key → Connect.
5. Copy the invite link and send it to your friend. Both collaborators must use the same room URL and Supabase project.

### Security note
The included SQL uses permissive anonymous room access for a low-friction invite-only planning demo. Anyone who obtains a room URL can read and edit that room. Do not store sensitive personal information, payment details, or private documents. For a private production deployment, enable Supabase Auth and use authenticated room-membership policies. Never put a Supabase `service_role` key in browser code.

## Data model
A single `trip_workspaces` row stores the JSON payload for each room. Supabase Realtime broadcasts updates to collaborators. Browser local storage is a local fallback/cache.

## Customise
Edit `index.html` to update itinerary, dates, destinations, hotels, branding, or checklist. Distances and durations are planning estimates; verify live routes and all operating hours before travel.

## License
MIT — see `LICENSE`.
