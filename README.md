# Legacy & Life

A mobile-first life insurance and retirement education website with conversion flows, scholarship interest capture, educational tools, consent tracking, persistent lead storage, and a protected agent dashboard.

## Local setup

1. Install Node.js 22.13 or newer.
2. Run `npm install`.
3. Run `npm run dev` and open the printed local URL.
4. The public site is available at `/`; the protected lead dashboard is at `/admin`.

## Data and authentication

The deployed Sites version uses the configured `DB` binding for durable lead, scholarship, and consent records. The dashboard uses platform-managed sign-in and enforces authentication on both the page and API endpoints. Database tables and indexes are initialized safely at runtime; Drizzle definitions live in `db/schema.ts` for migrations and typed access.

## Before production launch

- Replace the business name, address, phone, email, licensing, and scheduling placeholders.
- Have counsel review Privacy Policy, Terms of Use, SMS Terms, insurance disclaimers, consent wording, and state-specific requirements.
- Configure the final domain in metadata and approved access policies for `/admin`.
- Add verified testimonials only; placeholder cards must not be published as customer claims.
- Connect desired email/SMS/CRM/calendar automations. Do not enable automated marketing without separately recorded consent.
- Configure analytics IDs for GA4, Meta Pixel, and TikTok Pixel only after consent and privacy controls are approved.

## Checks

Run `npm run lint`, `npx tsc --noEmit`, and `npm run build` before each release.
