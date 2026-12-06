# AI Interview Prep

A full-stack web app that helps students, freshers and job seekers prepare for
technical programming interviews. Users answer realistic interview questions by
typing or speaking, and an AI evaluates their understanding, scores the answer
and explains how to improve.

**Live demo:** https://ai-interview-prep-smoky-xi.vercel.app/

![Landing page](docs/screenshots/landing.png)
![Interview feedback](docs/screenshots/feedback.png)
![Report](docs/screenshots/report.png)

## Features

- **5 languages, 225 questions:** Python, Java, C, C++, JavaScript. Each has 3
  rounds (Fundamentals, Intermediate, Advanced / Job) of 15 questions, shuffled
  for every attempt.
- **Two modes:** Practice (instant feedback) and Mock Interview (feedback and
  report after the whole interview).
- **Text and voice answers** (browser speech-to-text), with a configurable
  per-question timer.
- **AI evaluation** with Google Gemini: score out of 10, correctness,
  understanding, explanation quality, what was done well, what was missed,
  suggestions and a sample improved answer. It judges understanding, not exact
  wording.
- **Interview report:** total score, round-wise scores, skills, strengths, weak
  topics, AI recommendations and every answer with its feedback.
- **My Performance:** private progress, score history, language-wise results
  and weak areas. This is a personal tracker, not a leaderboard.
- **Weak-area practice:** short sessions built from your lowest-scoring topics.
- **Admin panel:** dashboard stats, manage languages, questions and users.
  Access is controlled by a database role and checked on the server.

## Tech stack

Next.js (App Router, JavaScript) · Tailwind CSS · Supabase (PostgreSQL, Auth,
Row Level Security) · Google Gemini API · Vercel

## Security design

- Row Level Security on every table. Users can read only their own attempts,
  answers and results.
- The answer key (expected concepts and evaluation criteria) is hidden from
  browsers with column-level permissions. Only the server can read it.
- Scores and AI feedback are written only by the server. Users cannot write to
  those tables.
- Admin access uses a `role` column that users cannot change, and every admin
  page and action is re-checked on the server.
- API keys live only in server environment variables.
- The AI evaluator treats user answers as untrusted data to resist prompt
  injection, and per-user and global daily limits protect the API quota.

## Getting started

1. Clone the repository and install dependencies:

   ```bash
   npm install
   ```

2. Create a Supabase project and run the SQL files in `supabase/` in numeric
   order, then the files in `supabase/seed/` to load the question bank.

3. Create `.env.local`:

   ```
   NEXT_PUBLIC_SUPABASE_URL=
   NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=
   SUPABASE_SECRET_KEY=
   GEMINI_API_KEY=
   GEMINI_MODEL=
   ```

4. Start the app:

   ```bash
   npm run dev
   ```

5. To create an admin, set `role = 'admin'` for your user in the `profiles`
   table.

## Deployment

Deployed on Vercel. Add the same environment variables in the project settings
and set the Supabase Site URL and redirect URLs to the deployed address.

## Author
Varsha