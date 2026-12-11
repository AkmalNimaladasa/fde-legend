# FDE LEGEND

**From zero to world-class Forward Deployed Engineer.**

FDE LEGEND is a mobile-first, gamified engineering learning platform designed to take a motivated beginner from programming fundamentals to practical AI engineering and Forward Deployed Engineering.

## What is included

- 12 structured learning schools spanning computer science, programming, developer workflow, full-stack, APIs, AI, ML, cloud, software engineering, FDE, MCP/agents, and research.
- Lesson reader with explanations, examples, and knowledge checks.
- XP, ranks, achievements, streak tracking, and a skill dashboard.
- Guided beginner coding exercises.
- Enterprise FDE scenario simulator.
- Local progress persistence.
- Installable PWA shell and offline caching.
- Optional Supabase schema and environment scaffold.

## Run locally

Requirements: Node.js 20+ and npm.

```bash
npm install
npm run dev
```

Create a production build:

```bash
npm run build
npm run preview
```

## Optional Supabase setup

1. Create a Supabase project.
2. Run `supabase-schema.sql` in the SQL editor.
3. Copy `.env.example` to `.env.local`.
4. Set `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY`.

The current learning experience stores progress locally. The SQL schema is a foundation for adding authenticated cross-device sync; do not expose a service-role key in a browser app.

## Deployment

This is a Vite application and can be deployed to Vercel, Netlify, Cloudflare Pages, or GitHub Pages. Configure the build command as `npm run build` and output directory as `dist`. For GitHub Pages, configure the Vite base path to match the repository path.

## Product principles

- Teach fundamentals, not just tool usage.
- Explain code before asking learners to modify it.
- Use mastery checks and practical projects.
- Make progress visible without manipulative engagement loops.
- Treat $1M compensation as an aspirational outcome, not a promise or a guaranteed career result.

## Current limitations

This foundation does not yet include a secure remote multi-language execution sandbox, production push-notification delivery, or authenticated cross-device progress synchronization. These require additional infrastructure and configuration. The simulator and code exercises are learning tools, not a production IDE.

## License

MIT. See [LICENSE](./LICENSE).
