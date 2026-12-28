# Wardrobe valet

A phone-first web app for men's dressing: build a look for a dress code and get it approved or sent back, keep a closet, check events against it, and plan packing lists.

## Files

- `index.html`: the whole app (markup, styles and script in one file)
- `manifest.webmanifest`, `icon-*.png`: make it installable on a phone's home screen
- `sw.js`: offline support (network first, cached copy when offline)
- `supabase/schema.sql`, `vendor/`: optional accounts (see below)
- `privacy.html`: privacy policy draft
- `.nojekyll`: tells GitHub Pages to serve the files as they are

## Install on a phone

Open the site's address in the phone's browser.

- iPhone (Safari): Share, then "Add to Home Screen".
- Android (Chrome): menu, then "Add to Home screen" or "Install app".

## Data

Without an account, everything is stored on the phone, in the browser's storage for this site. Use Guide > Back up to keep a copy.

## Accounts (optional)

Sign-in is off until the two `valet-sb-*` meta tags in `index.html` are filled in. With them set, the Guide tab offers sign-in with Google or with email and password, and the closet, events, trips and looks sync to a Supabase database.

Setup:

1. Create a Supabase project.
2. Run `supabase/schema.sql` once in the project's SQL editor. It creates the `records` table, the row level security policies (each account reads and writes only its own rows) and the `delete_my_account` function.
3. In `index.html`, set `valet-sb-url` to the project URL and `valet-sb-key` to the **publishable** key. Never put the secret key here: it bypasses row level security.
4. In Supabase, set the Site URL to the app's address and add the same address to the redirect allow list.
5. For Google: create a "Web application" OAuth client in Google Cloud, with the app's origin under Authorized JavaScript origins and `https://<project-ref>.supabase.co/auth/v1/callback` under Authorized redirect URIs. Enter its client ID and secret in Supabase under the Google provider.
6. For email and password without an email-sending service, turn off "Confirm email" in Supabase. There is no password reset until custom SMTP is set up.

The Supabase client library is vendored at `vendor/supabase-2.120.0.js` (MIT licence, from the `@supabase/supabase-js` npm package) so the app loads no code from other sites.

## Photo and invitation reading

Off by default on a self-hosted copy. To turn it on, set the `valet-api` meta tag in `index.html` to the address of a service that accepts `POST {prompt, images: [base64 JPEG]}` and returns `{text}`. Never put an API key in this repository.
