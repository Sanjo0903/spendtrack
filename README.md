# SpendTrack — Public app, private accounts

This version is prepared as an installable Progressive Web App (PWA). Friends can visit the same public website and create their own accounts. Supabase Auth identifies each user; the existing Row Level Security (RLS) policies restrict each account to its own transactions and budget.

## Important: your existing database and data

Your Supabase project is separate from the website host. Keep using the same Supabase project so your existing transactions remain available. **Do not run `schema.sql` again** if you already ran it successfully and the `transactions` and `settings` tables and RLS policies are present. This package does not contain your private project credentials; copy your existing Project URL and Publishable/anon key into `index.html` where the placeholders appear. The publishable key is designed for browser use; never put a `service_role` or `sb_secret_` key in this file.

## What changed

- Public registration and sign-in wording for multiple users.
- Per-user transaction and budget isolation remains enforced by Supabase RLS.
- PWA manifest, app icons, service worker, and standalone display mode for Add to Home Screen.
- A lightweight cached app shell; live account data still requires an internet connection.

## Publish without Netlify: GitHub Pages

1. Create or sign in to a GitHub account.
2. Create a repository named `spendtrack` (a public repository is simplest for GitHub Pages on a free personal account).
3. Upload the contents of this folder to the repository root: `index.html`, `manifest.webmanifest`, `service-worker.js`, and the `icons` folder. Do not upload the SQL file unless you want to keep it as project documentation.
4. In the repository, open **Settings → Pages**. Under Build and deployment, choose **Deploy from a branch**, select `main` and `/ (root)`, then Save.
5. Wait for GitHub Pages to publish. Your site will have a URL similar to `https://YOUR-USERNAME.github.io/spendtrack/`.
6. In Supabase, open **Authentication → URL Configuration**. Set **Site URL** to that exact HTTPS URL and add it under **Redirect URLs**. Save.
7. Test signup using a second email account. Confirm the email if required, then sign in. Test that the second account sees no transactions from your account.

### Important security note about a public repository

The website source and Supabase publishable key are visible to visitors in a static website. That is expected. Security must come from the Supabase RLS policies, not from hiding the URL or key. Verify that RLS is enabled on both tables and the policies check `auth.uid() = user_id` before inviting friends. Never expose the Supabase service-role/secret key.

## Install on a phone

- iPhone: open the published HTTPS site in Safari → Share → Add to Home Screen.
- Android: open the site in Chrome → menu → Install app / Add to Home screen.

The installed app launches in a standalone window, but it is still a web app backed by your hosted site and Supabase. It is not a fully offline banking app.

## Custom domain / removing the GitHub Pages address

You can connect a domain you own in **Settings → Pages → Custom domain** and configure the DNS records GitHub provides. This replaces the `github.io` address; it does not remove the need for web hosting.

## Limits

- No automatic bank/Navi/UPI transaction feeds.
- Internet is required to sign in and sync data.
- This is a starter spending tracker, not audited financial software.
