# Wardrobe valet

A phone-first web app for men's dressing: build a look for a dress code and get it approved or sent back, keep a closet, check events against it, and plan packing lists.

## Files

- `index.html`: the whole app (markup, styles and script in one file)
- `manifest.webmanifest`, `icon-*.png`: make it installable on a phone's home screen
- `sw.js`: offline support (network first, cached copy when offline)
- `.nojekyll`: tells GitHub Pages to serve the files as they are

## Install on a phone

Open the site's address in the phone's browser.

- iPhone (Safari): Share, then "Add to Home Screen".
- Android (Chrome): menu, then "Add to Home screen" or "Install app".

## Data

Everything is stored on the phone, in the browser's storage for this site. Use Guide > Back up to keep a copy.

## Photo and invitation reading

Off by default on a self-hosted copy. To turn it on, set the `valet-api` meta tag in `index.html` to the address of a service that accepts `POST {prompt, images: [base64 JPEG]}` and returns `{text}`. Never put an API key in this repository.
