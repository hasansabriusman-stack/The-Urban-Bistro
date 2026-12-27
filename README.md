# The Urban Bistro

Premium black-and-gold restaurant website demo built with HTML, CSS and vanilla JavaScript. Supabase provides customer reviews, reservation requests, online order requests and admin review moderation.

## Preview locally
Open `index.html` in a browser. Without Supabase credentials the site runs in preview/demo mode; form submissions are not stored.

## GitHub Pages deployment
1. Open **Settings → Pages** in this repository.
2. Under **Build and deployment**, choose **Deploy from a branch**.
3. Select branch **main**, folder **/ (root)**, then Save.
4. Wait for GitHub Pages to publish. Expected URL: `https://hasansabriusman-stack.github.io/The-Urban-Bistro/`

## Configure real Supabase feedback and bookings
1. Create a project at https://supabase.com/.
2. Open **SQL Editor**, paste and run `supabase/schema.sql`.
3. In **Project Settings → API**, copy the Project URL and anon/public key.
4. In `index.html`, replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY`.
5. Commit the change and wait for Pages to redeploy.
6. In Supabase SQL Editor, add your own admin email: `insert into public.admins(email) values ('you@example.com');`
7. Open the website, scroll to **Team login**, enter that email and use the magic link. Only emails in the admins table can moderate reviews.

The anon key is designed for browser use; never put a Supabase service-role key in frontend code. Database access is protected with Row Level Security policies in the SQL file.

## Current demo behavior
- Responsive restaurant landing page, sample menu and food photos.
- Menu cart with demo checkout; with Supabase configured it saves order requests.
- Real review submission; reviews stay pending until an authorized admin approves them.
- Reservation request form saved to Supabase.
- Admin email magic-link login and approve/delete review actions.
- Replace sample address, opening hours, menu, photos and contact details before presenting this as a real restaurant.

## Important
This is a demo template, not a payment processor. No card payments are collected. Connect a compliant payment provider only when the restaurant owner supplies their own account and credentials.