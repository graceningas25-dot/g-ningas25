# Lantern Library (standalone site with real accounts)

Static site: `index.html`, `config.js`, `schema.sql`. No build step.
Accounts, Google login and Facebook login run on Supabase (free tier is enough to start).

## 1. Create the Supabase project
1. Create a project at supabase.com.
2. SQL Editor: paste and run `schema.sql`.
3. Project Settings > API: copy the Project URL and the anon public key into `config.js`.

## 2. Host the site first
Deploy this folder to any static host (Netlify, Vercel, Cloudflare Pages, GitHub Pages).
You need the final site address for the steps below, for example `https://lantern.example.com/`.

## 3. Tell Supabase where the site lives
Authentication > URL Configuration:
- Site URL: your site address
- Redirect URLs: add the same address (and `http://localhost:8000/` for local testing)

## 4. Email accounts
Authentication > Providers > Email is on by default. Leave "Confirm email" on for real use.

## 5. Google login
1. Google Cloud Console > APIs & Services > Credentials > Create OAuth client ID (Web application).
2. Authorized redirect URI: the callback URL shown on Supabase's Google provider page
   (looks like `https://YOUR-PROJECT.supabase.co/auth/v1/callback`).
3. Paste the client ID and secret into Supabase > Authentication > Providers > Google, and enable it.

## 6. Facebook login
1. developers.facebook.com > Create App > add the "Facebook Login" product.
2. Valid OAuth Redirect URI: the same Supabase callback URL.
3. Paste the App ID and App Secret into Supabase > Authentication > Providers > Facebook, and enable it.
4. Facebook apps start in Development mode, so only listed testers can sign in until you switch the app to Live.

## Test locally
`python3 -m http.server 8000` in this folder, then open http://localhost:8000/

## Notes
- Each person's reading place, reader settings and added books are stored in one row of `library`, visible only to that person.
- Until `config.js` has real keys, the buttons show a "not set up yet" message and the site keeps working in guest mode.
- Add the site's privacy policy URL in the Google and Facebook consoles; both require one before going public.
