# AI Interview Prep

An AI-powered platform that helps students, freshers and job seekers prepare for technical programming interviews. Pick a language, answer real interview questions by typing or speaking, and get a score, detailed feedback and a personal progress report.

**Live demo:** https://ai-interview-prep-smoky-xi.vercel.app/

![Landing page](docs/screenshots/landing.png)
![Interview report](docs/screenshots/Dashboard.png)
![My Performance](docs/screenshots/QuestionAttempt.png)

## Features

### For learners
- **8 languages, 720 questions:** Python, Java, C, C++, JavaScript, SQL, TypeScript and C#. Every language has 3 rounds: Fundamentals, Intermediate and Advanced / Job. Each interview draws 15 random questions per round, so retries are never identical.
- **Practice Mode and Mock Interview Mode:** instant feedback after each answer, or realistic interviews with the full evaluation at the end.
- **Text and voice answers:** speak your answer with browser speech-to-text, review the text, then submit. Both methods use the same evaluation.
- **Configurable timer:** a per-question countdown that is only a guide in Practice Mode and auto-submits in Mock Mode.
- **AI evaluation (Google Gemini):** judges understanding, not exact wording. Returns an overall score out of 10, correctness, technical understanding and explanation quality, what you did well, what you missed, incorrect statements, suggestions and a sample improved answer.
- **Interview report:** total score, percentage, round-wise scores, skills, strengths, weak topics, AI recommendations, and every answer with its feedback.
- **My Performance:** your own latest and best scores, attempts, language-wise results, round and topic breakdowns, and progress over time. This is a personal tracker, not a leaderboard.
- **Weak-area practice:** short sessions built from your lowest-scoring topics.
- **Privacy controls:** delete individual attempts, clear your whole history, or delete your account and all data from the Settings page.

### For admins
- Role-protected **Admin Panel** with dashboard statistics (users, completed interviews, questions, languages).
- **Manage languages:** add, edit, hide and delete.
- **Manage questions:** add, edit, hide and delete, with topic, round, difficulty, expected concepts and evaluation criteria, plus a question bank health check.
- **Manage users:** registered users, activity and interview attempts.

## Tech stack

| Area | Technology |
|---|---|
| Frontend | Next.js (App Router, Cache Components), React, JavaScript |
| Styling | Tailwind CSS |
| Backend and database | Supabase (PostgreSQL, Auth, Row Level Security) |
| AI evaluation | Google Gemini API |
| Voice input | Web Speech API (browser speech-to-text) |
| Hosting | Vercel |

## How it works

```
Browser (Next.js pages and components)
   |
   |-- Supabase Auth ........... sign up, log in, sessions (cookies)
   |
   |-- Server actions and route handlers (Next.js, server only)
   |      |-- verify the logged-in user
   |      |-- read the hidden answer key
   |      |-- call the Gemini API (key never reaches the browser)
   |      `-- write scores and feedback
   |
   `-- Supabase PostgreSQL (Row Level Security on every table)
          profiles, languages, questions, interview_attempts,
          user_answers, evaluation_results, ai_usage_log
```

## Security design

- **Row Level Security** on every table: users can only read their own attempts, answers and results.
- **The answer key is hidden.** Expected concepts and evaluation criteria are protected with column-level permissions and are only read by server code.
- **Scores are written only by the server.** Users cannot write to evaluation tables from the browser.
- **Admin access is role-based.** The `role` column cannot be changed by users, and every admin page and action is re-checked on the server.
- **Secrets stay on the server.** The Gemini key and the Supabase secret key are never exposed to the browser.
- **Prompt-injection protection.** User answers are treated as untrusted data by the AI evaluator, and all AI output is validated before it is saved.
- **Usage limits.** Per-user and global daily limits on AI evaluations protect the API quota, backed by a usage log that history deletion cannot reset.
- **Route protection.** Private pages redirect logged-out visitors to the login page.

## Project structure

```
src/
  app/
    admin/              admin dashboard, languages, questions, users
    auth/               email confirmation route and error page
    dashboard/          language selection, recent attempts
    interview/          interview setup, question screen, evaluation
    report/             interview reports and AI recommendations
    my-performance/     personal progress
    settings/           profile and account deletion
    login/ signup/ about/ contact/ privacy/ terms/
  components/           reusable UI (interview runner, voice input, feedback card...)
  lib/
    gemini.js           AI evaluation (server only)
    recommendations.js  AI recommendations (server only)
    report.js           score calculations
    limits.js           daily AI usage limits
    supabase/           browser, server, admin and proxy clients
  proxy.js              session refresh and route protection
supabase/               numbered SQL files and question seed files
```

## Getting started

### Prerequisites
- Node.js 20 or newer
- A free [Supabase](https://supabase.com) project
- A [Google AI Studio](https://aistudio.google.com) API key for Gemini

### 1. Clone and install

```bash
git clone https://github.com/YOUR-USERNAME/ai-interview-prep.git
cd ai-interview-prep
npm install
```

### 2. Environment variables

Create a file named `.env.local` in the project root:

```
NEXT_PUBLIC_SUPABASE_URL=your_supabase_project_url
NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY=your_supabase_publishable_key
SUPABASE_SECRET_KEY=your_supabase_secret_key
GEMINI_API_KEY=your_gemini_api_key
GEMINI_MODEL=gemini-flash-latest
```

Never commit this file. `SUPABASE_SECRET_KEY` and `GEMINI_API_KEY` must only exist on the server.

### 3. Set up the database

In the Supabase SQL Editor, run the files in `supabase/` in numeric order (`001` to `012`), then load the question bank from `supabase/seed/` (one file per language, plus the extra sets). Each seed file must be run once.

### 4. Create your admin account

Sign up in the app, then run this in the SQL Editor:

```sql
update public.profiles
set role = 'admin'
where id = (select id from auth.users where email = 'YOUR-EMAIL@example.com');
```

### 5. Run the app

```bash
npm run dev
```

Open http://localhost:3000.

## Scripts

| Command | What it does |
|---|---|
| `npm run dev` | Start the development server |
| `npm run build` | Create a production build |
| `npm start` | Run the production build |

## Deployment

1. Push the repository to GitHub.
2. Import it in [Vercel](https://vercel.com).
3. Add the same five environment variables in the project settings.
4. In Supabase, set the **Site URL** and **Redirect URLs** (Authentication, URL Configuration) to your Vercel address.

## Roadmap

- Forgot-password flow with a custom email provider
- Email confirmation on signup
- More languages and frameworks
- Progress graphs by topic

## Disclaimer

Scores and feedback are generated by AI. They are practice guidance and do not predict the outcome of any real interview.

## Author

**Varsha**
[GitHub](https://github.com/varshanayak123) 