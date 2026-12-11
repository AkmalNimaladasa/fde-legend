# FDE LEGEND

**From Zero to World-Class Forward Deployed Engineer.**

A dark-first, mobile-first engineering learning PWA. The current foundation includes a responsive dashboard, 12 starter curriculum schools, lesson explanations and knowledge checks, local progress/XP, an FDE discovery scenario, a project ladder, and an installable application shell.

## Implemented in this foundation
- Responsive desktop and mobile interface.
- 12 curriculum schools with 39 starter lessons, examples, exercises and FDE connections.
- Lesson navigation, knowledge checks and completion tracking.
- XP, daily learning streaks, achievements and curriculum search.
- FDE customer-discovery scenario.
- Starter project ladder.
- Constrained Python `print()` code lab with no arbitrary code execution.
- PWA manifest and service worker shell caching.
- Email/password sign-up and sign-in UI, plus password recovery, wired to Supabase when configured.
- Optional cloud progress sync through Supabase when configured.

## Not yet implemented / needs verification
- Push notifications and reminder scheduling.
- Secure isolated multi-language code execution (the current version does not execute arbitrary code).
- Full lesson catalogue, adaptive testing, spaced repetition, detailed project walkthroughs, AI tutor and automated FDE assessment.
- Push notifications and reminder scheduling.
- Cross-device sync requires a configured Supabase project and the supplied SQL schema to be applied.

## Run locally

Requires Node.js 22 or a compatible current LTS release and npm.

```bash
npm install
cp .env.example .env.local
npm run dev
```

Open the local URL printed by Vite. Supabase is optional for the demo UI. To enable email/password sign-up, sign-in and progress sync, set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in `.env.local`.

## Supabase setup

1. Create a Supabase project.
2. In Authentication → Providers, enable Email and email/password sign-in.
3. Run `supabase-schema.sql` in the SQL editor.
4. Add the project URL and anon/public key to `.env.local`.
5. Never put the service-role key in frontend code.

The schema enables row-level security so users can access only their own profile and progress records. Progress is saved locally in demo mode and synced to Supabase after a user signs in and configures the backend.

## Build

```bash
npm run build
npm run preview
```

A GitHub Actions workflow runs `npm install` and `npm run build` on every push and pull request to `main`. The latest verified run passed: https://github.com/AkmalNimaladasa/fde-legend/actions/runs/48765281064. This confirms the production build, not live deployment or production backend behaviour.

## Deployment

The repository is not yet deployed as a live public app. Deploy the Vite build output (`dist/`) to a static host such as Vercel, Netlify or Cloudflare Pages. Configure `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in the host's environment settings. For client-side routing in future versions, configure SPA fallback rewrites.

## Product principles

- Teach prerequisites; do not skip foundations.
- Reward learning, not empty screen time.
- Treat XP as motivation, not proof of competence.
- Label simulated, local-only and production-backed features honestly.
- Build the secure backend before claiming multi-device persistence or code execution.

## Licence

MIT.
