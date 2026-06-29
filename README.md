# VELORA PRO+ SIGNAL

> **Smart Signals. Stronger Trades.**
>
> A premium, dark-luxury fintech platform delivering AI-powered BUY/SELL trading signals on NIFTY 50 & BankNIFTY options. The VELORA PRO+ indicator is an **invite-only Pine Script on TradingView** that runs on a **FREE TradingView account** — members join via Telegram, receive a private invite-only link, and the signals appear live on their charts.

![VELORA PRO+ SIGNAL](public/velora-logo.png)

---

## ✨ Features

- **Dark luxury fintech design** — deep purple (`#2E0F62`) + black + gold (`#D4AF37`) + white, glassmorphism panels, purple/gold glow accents. BUY = green (`#4CAF50`), SELL = red (`#E53935`).
- **Luxury loading screen** — spinning gold ring + logo pulse + progress bar.
- **100vh hero** — muted looping green/red ribbon video background, floating candle sprites, logo reveal, animated stat counters, dual CTAs.
- **How It Works** — 4-step AI signal flow.
- **Institutional features grid** — 12 cards (AI Confirmation, Trend Detection, EMA/VWAP/RSI, Liquidity, Smart Alerts…) with 3D hover tilt.
- **VELORA AI Signal Demo** — custom SVG candlestick signal cards with EMA overlay, Entry/SL/TP1–TP3 lines, risk-reward boxes, confidence gauge, live fetch from `/api/signals/today`.
- **Invite-Only TradingView Access** — 4-step flow explaining how members get the permission-locked indicator on a FREE TradingView account.
- **Performance** — animated SVG equity curve + stat counters (78% win rate, +64.3% YTD).
- **Pricing** — single **VELORA PRO+** membership card with "Buy Now" → Telegram.
- **Testimonials, FAQ** (accordion, "Contact Us" → Telegram), **Contact** (Telegram-only, Mon–Sun 9 AM–9 PM IST), **Blog**, sticky **Footer** with legal disclaimer.
- **Auth modals** — Login / Register with Google button (NextAuth-ready).
- **SEO** — Lighthouse 100 target, SSR/SSG, unique metadata + OG tags, JSON-LD-ready, `robots.txt`, WCAG AA contrast, ARIA labels.
- **Responsive** — mobile-first, hamburger nav, sticky footer.
- **Telegram-only support** — no email; open 7 days a week.

---

## 🧱 Tech Stack

| Layer | Technology |
|------|------------|
| Framework | **Next.js 16** (App Router) + **React 19** |
| Language | **TypeScript 5** |
| Styling | **Tailwind CSS 4** + **shadcn/ui** (New York) + **Lucide** icons |
| Animation | **Framer Motion** + GSAP-ready |
| Database | **Prisma ORM** (SQLite for dev → MongoDB/Postgres for prod) |
| Auth | **NextAuth.js v4** (Google OAuth, Email/OTP, JWT, optional TOTP 2FA) |
| Payments | **Cashfree** (primary) / **Razorpay** (fallback) |
| Messaging | **Telegram Bot API** (group invites + signal alerts) |
| Email | **Resend** (transactional — auth OTP only, not a support channel) |
| Media | Cloudinary (optional) |
| Hosting | **Vercel** |

---

## 📁 Project Structure

```
velora-pro-plus-signal/
├─ src/
│  ├─ app/
│  │  ├─ layout.tsx              # Root layout, fonts, SEO metadata
│  │  ├─ page.tsx                # Single-page landing site (all sections)
│  │  ├─ globals.css             # Dark luxury theme + glassmorphism utilities
│  │  └─ api/
│  │     ├─ signals/today/route.ts
│  │     ├─ performance/route.ts
│  │     ├─ contact/route.ts
│  │     ├─ newsletter/route.ts
│  │     └─ auth/{login,register}/route.ts
│  ├─ components/
│  │  ├─ sections/               # Navbar, Hero, HowItWorks, Features,
│  │  │                          # Signals, InviteAccess, Performance,
│  │  │                          # Pricing, Testimonials, Faq, Contact,
│  │  │                          # Blog, Footer
│  │  ├─ velora/                 # AnimatedCounter, FloatingCandles,
│  │  │                          # CandleChart, SignalCard, EquityChart,
│  │  │                          # AuthModals, LoadingScreen, SiteShell
│  │  └─ ui/                     # shadcn/ui component library
│  ├─ lib/
│  │  ├─ brand.ts                # Single source of truth (BRAND, NAV, FAQS, etc.)
│  │  ├─ db.ts                   # Prisma client
│  │  └─ utils.ts                # cn() helper
│  └─ hooks/                     # use-toast, use-mobile
├─ prisma/
│  └─ schema.prisma              # User, Signal, OpenTrade, Payment, Coupon,
│                                # ContactMessage, NewsletterSubscriber
├─ public/
│  ├─ velora-logo.png            # VELORA PRO+ SIGNAL logo
│  ├─ hero-ribbons.mp4           # Silent looped hero background video
│  ├─ logo.svg
│  └─ robots.txt
├─ .env.example                  # All environment variables (documented)
├─ .gitignore
├─ vercel.json                   # Vercel deployment config
├─ next.config.ts
├─ tailwind.config.ts
├─ tsconfig.json
├─ components.json               # shadcn/ui config
├─ eslint.config.mjs
├─ postcss.config.mjs
├─ package.json
└─ README.md                     # This file
```

---

## 🚀 Quick Start (Local Development)

### Prerequisites
- **Node.js 20+** or **Bun** (recommended)
- A free TradingView account (for understanding the product context)

### 1. Clone & install
```bash
git clone <your-github-repo-url> velora-pro-plus-signal
cd velora-pro-plus-signal
bun install          # or: npm install / pnpm install
```

### 2. Configure environment
```bash
cp .env.example .env
# Edit .env — at minimum set DATABASE_URL and NEXTAUTH_SECRET
```
Generate a NextAuth secret:
```bash
openssl rand -base64 32
```

### 3. Set up the database
```bash
bun run db:push      # creates the SQLite db + tables from schema.prisma
```

### 4. Run the dev server
```bash
bun run dev          # http://localhost:3000
```

Open `http://localhost:3000` in your browser. ✅

### 5. Lint
```bash
bun run lint
```

---

## 🔑 Environment Variables

All variables are documented in [`.env.example`](./.env.example). The minimum required for local dev:

| Variable | Purpose |
|----------|---------|
| `DATABASE_URL` | SQLite path (dev) or MongoDB/Postgres URI (prod) |
| `NEXTAUTH_SECRET` | JWT signing secret (`openssl rand -base64 32`) |
| `NEXTAUTH_URL` | App URL (`http://localhost:3000` dev, `https://<vercel>.vercel.app` prod) |

**Production-only** (add on Vercel): `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET`, `TELEGRAM_BOT_TOKEN`, `TELEGRAM_CHAT_ID`, `CASHFREE_APP_ID`, `CASHFREE_SECRET_KEY`, `RESEND_API_KEY`, `EMAIL_FROM`.

The public Telegram group link is centralized in `src/lib/brand.ts` (`BRAND.telegramUrl`) and currently set to `https://t.me/+ARdtL8MZ_K9iZDM1`.

---

## ▲ Deploy to Vercel

This project is **100% Vercel-compatible** out of the box.

### Option A — One-click via Vercel Dashboard
1. Push this repo to GitHub.
2. Go to [vercel.com/new](https://vercel.com/new) → import the repo.
3. Vercel auto-detects Next.js. The build command (`prisma generate && next build`) and install command (`bun install`) are pre-configured in `vercel.json` + `package.json`.
4. Add the environment variables (from `.env.example`) in **Project Settings → Environment Variables**.
5. Click **Deploy**.

### Option B — via Vercel CLI
```bash
npm i -g vercel
vercel              # preview deploy
vercel --prod       # production deploy
```

### Notes
- `vercel.json` sets the **BOM1** region (Mumbai) for low latency to Indian NIFTY traders — change to your nearest region if needed.
- Security headers (`X-Content-Type-Options`, `X-Frame-Options`, `Referrer-Policy`, `Permissions-Policy`) are pre-configured.
- Static assets in `/public` get a 1-year immutable cache header.
- `postinstall: prisma generate` ensures the Prisma Client is generated on every Vercel build.

### Switching the database for production
SQLite (a local file) won't persist across Vercel serverless instances. For production, switch to a hosted DB:

1. Create a **MongoDB Atlas** cluster (free tier) or a **Postgres** instance (Vercel Postgres / Neon / Supabase).
2. Update `prisma/schema.prisma` `datasource db` provider if needed (`mongodb` or `postgresql`).
3. Set `DATABASE_URL` to the hosted URI on Vercel.
4. Run `bun run db:push` locally once to sync schema, then deploy.

---

## 🔌 API Routes

| Route | Method | Auth | Description |
|-------|--------|------|-------------|
| `/api/signals/today` | GET | — | Today's AI signals (idempotent seed + static fallback) |
| `/api/performance` | GET | — | Performance metrics + equity curve data |
| `/api/contact` | POST | — | Save a contact message to DB |
| `/api/newsletter` | POST | — | Upsert a newsletter subscriber (idempotent) |
| `/api/auth/login` | POST | — | Mock JWT login (NextAuth-ready) |
| `/api/auth/register` | POST | — | Mock register (NextAuth + bcrypt-ready) |

---

## 🗄️ Database Models (Prisma)

`User`, `Signal`, `OpenTrade`, `Payment`, `Coupon`, `ContactMessage`, `NewsletterSubscriber` — see [`prisma/schema.prisma`](./prisma/schema.prisma).

---

## 📜 Disclaimer

> **Educational Purposes Only.** Trading involves risk. Past performance is not indicative of future results. VELORA PRO+ SIGNAL is **not SEBI-registered** financial advice.

This disclaimer is displayed in the footer of every page.

---

## 🤝 Support

The VELORA desk is online **Monday – Sunday, 9:00 AM – 9:00 PM IST**.

- **Telegram (primary):** [https://t.me/+ARdtL8MZ_K9iZDM1](https://t.me/+ARdtL8MZ_K9iZDM1)
- No public email channel — Telegram only.

---

## 📄 License

Proprietary © VELORA PRO+ SIGNAL. All rights reserved.

---

## 🙏 Credits

- Design language inspired by the client's brand brief, candlestick chart screenshots, and the green/red ribbon hero video (all provided).
- UI built with [shadcn/ui](https://ui.shadcn.com/), [Radix UI](https://www.radix-ui.com/), [Lucide](https://lucide.dev/), [Framer Motion](https://www.framer.com/motion/), and [Tailwind CSS](https://tailwindcss.com/).
- Powered by [Next.js](https://nextjs.org/) and [Vercel](https://vercel.com/).
