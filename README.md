# Clarity — deploy guide

Your honest AI stock analyst. This is a self-contained web app you host for free.
No coding required to launch — just copy, paste, and click.

**Files in this folder**
- `index.html` — the entire app
- `config.js` — where you paste your 2 secret-safe keys
- `supabase_setup.sql` — one-time database setup
- `README.md` — this guide

---

## What you're setting up

- **Vercel** hosts the app (free, gives you HTTPS + a public link).
- **Supabase** handles accounts + stores each user's portfolio (free).
- **Row-Level Security** means each person can only ever see *their own* data — even though the app runs in the browser. This is the "nobody can steal my users' data" guarantee.

You can preview `index.html` right now by double-clicking it — it runs in **demo mode** (data stays in your browser only). Follow the steps below to switch on real accounts.

---

## Step 1 — Create your database (Supabase)

1. Go to **supabase.com** → sign up (free) → **New project**. Pick a name and a strong database password. Wait ~2 min for it to spin up.
2. Left sidebar → **SQL Editor** → **New query**.
3. Open `supabase_setup.sql`, copy everything, paste it in, click **Run**. You should see "Success".
4. Left sidebar → **Project Settings** (gear) → **API**. Copy these two values:
   - **Project URL**
   - **Project API keys → `anon` `public`** (NOT `service_role`)

## Step 2 — Turn on secure email sign-up

1. Supabase → **Authentication** → **Providers** → make sure **Email** is enabled.
2. **Authentication** → **Sign In / Providers** → keep **"Confirm email"** ON (recommended — stops fake signups).

## Step 3 — Paste your keys

1. Open `config.js`.
2. Replace `YOUR_SUPABASE_URL` and `YOUR_SUPABASE_ANON_KEY` with the two values from Step 1.4.
3. Save.

> The `anon` key is **designed to be public** — it's safe in the browser because Row-Level Security does the real protection. Never put the `service_role` key in this file.

## Step 4 — Put it online (Vercel)

**Easiest (drag & drop):**
1. Go to **vercel.com** → sign up (free).
2. Search Vercel for **"deploy static site"** / use the **"Add New → Project → Deploy"** flow, or install the free **Vercel CLI** and run `vercel` inside this folder.
3. Drag this whole folder in when prompted. Vercel serves `index.html` automatically.
4. You get a live `https://...vercel.app` link. Done.

**Recommended (updates auto-deploy):**
1. Put this folder in a **GitHub** repo (github.com → New repository → upload files).
2. Vercel → **Add New → Project → Import** your repo → **Deploy**.
3. Every time you change a file on GitHub, Vercel redeploys automatically.

## Step 5 — Lock the door (final privacy check)

In Supabase → **Authentication** → **URL Configuration**, set **Site URL** to your `vercel.app` link so confirmation emails point to the right place.

That's it. Share the link, create your account, and add your positions.

---

## Your privacy guardrails (what protects your users)

- 🔒 **HTTPS everywhere** — Vercel encrypts all traffic by default.
- 🔒 **Passwords are hashed by Supabase** (bcrypt) — we never see or store them.
- 🔒 **Row-Level Security** — the database refuses to return any row that isn't the logged-in user's. One user physically cannot read another's holdings.
- 🔒 **Public key ≠ secret key** — only the safe `anon` key ships in the browser. The `service_role` key stays out of the app entirely.
- 🔒 **Email confirmation** stops bots and fake accounts.

## Still to do before it's "real" (not just accounts)

The stock prices, news, insider data and factor scores are **sample data** right now. To make Clarity live, plug real feeds into the marked spots in `index.html`:
- **Prices / charts** → Alpaca (free)
- **Insider trades** → Form4API (free)
- **Congress trades** → Finnhub (free)
- **News** → Finnhub / Alpha Vantage (free)

Ask Nova's builder (me) to wire any of these in when you're ready.

---

*Clarity gives you information to make your own decisions — it is not a licensed financial advisor, and no analysis can predict markets with certainty.*
