# Corpus Callosum website (v01)

Static site for GitHub Pages. Pages: home, Hello Faces, privacy policy, support, delete account.
Custom domain: corpuscallosum.studio (set by the CNAME file).

## v07 — invite pages and app links
- `404.html` doubles as the invite page: GitHub Pages serves it for any unknown address, so
  `/l/CODE` (Pass the Laugh) and `/s/CODE` (Face Squad invite) fill themselves in from Supabase.
  It speaks the visitor's phone language (7 languages). Store buttons switch on at launch:
  set APP_STORE_URL and PLAY_URL at the top of its script.
- `.well-known/apple-app-site-association` and `.well-known/assetlinks.json` let iPhone and Android
  open those links straight in the app when it's installed. Replace YOUR_TEAM_ID and the two
  SHA-256 fingerprints before pushing.
- `.nojekyll` makes GitHub Pages serve the `.well-known` folder.

## v08
- Apple Team ID filled in (976GTMMFA5). Android: EAS upload-key fingerprint filled in. Add Google Play's app-signing fingerprint (Play Console → App integrity) once the app is on Google Play.
- /1/CODE also opens a laugh (a typed 1 looks like a lowercase L).
- "2 people" instead of "2 people in 1 countries".

## v09 — Hello Faces launch page (Dec 19, 2026)
- `hello-faces/index.html` is now the pre-launch landing page: hero, how it works, features, and a
  launch-day email sign-up. Emails go to the Supabase table `launch_signups` through the
  `join_launch_list` function (run `supabase/launch_signups.sql` once in the Supabase SQL editor).
- Launch day: set APP_STORE_URL and PLAY_URL at the top of the page's script (same as 404.html)
  and the sign-up form turns into download buttons.
- Track which platform sends sign-ups by adding `?ref=` to links, e.g. `/hello-faces/?ref=tiktok`.
- Studio home card now says "Coming soon"; the invite page no longer shows the Dec 10 date.

## v12
- Official App Store and Google Play badges replace the purple store buttons (assets/badges/). Unaltered artwork, equal 48px height, open in a new tab.
- Badge size set inline (immune to cached CSS); stylesheet links cache-busted with ?v=12 on every page.

## v11
- All App Store and Google Play buttons open in a new tab (target="_blank" rel="noopener").

## v10 — live site, system fonts, home page restored (Dec 28, 2026)
- Home page (`/index.html`) restored: v09 had accidentally copied the Hello Faces page over it, so its
  relative links (privacy.html, support.html…) pointed at pages that don't exist at the top level.
- Fonts: Bricolage Grotesque + Figtree replaced by the system font stack (SF Pro on iPhone/Mac, Roboto on
  Android, Segoe UI on Windows): the same fonts the app uses, nothing to download, prints cleanly.
- Hello Faces is live: store buttons on the home card, the Hello Faces page and the invite page (404.html);
  the launch-news sign-up form and its Supabase call are removed. Print styles added.
