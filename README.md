# PesaTrack

A responsive, offline-first personal finance app designed around Tanzanian shillings and local wallets.

## Features

- Installable PWA with offline app shell and IndexedDB storage.
- Income, expenses, accounts, budgets, bills, savings goals, debts and calendar items.
- TZS defaults with Tanzanian banks and mobile money providers.
- Cash flow charts, spending insights, simple forecasts and printable reports.
- Optional device PIN, encrypted backup and restore, CSV and JSON exports.
- Optional Supabase account sync with encrypted cloud records.

## Publish on GitHub Pages

The included Actions workflow deploys the static app when changes are pushed to `main`. In repository Settings → Pages, choose **GitHub Actions** as the deployment source. The project site URL is `https://eliassensotz-sketch.github.io/Pesa-Track/`.

## Cloud sync setup

Create a Supabase project and run `supabase.sql` in its SQL Editor. In PesaTrack Settings, enter the project URL and publishable key, then sign in or create a Supabase Auth account. Use the same sync passphrase on each device. Never put a Supabase service-role key in this public repository.

Financial records stay in the browser unless sync is configured. Export encrypted backups regularly.
