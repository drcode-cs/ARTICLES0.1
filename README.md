# EduPath — premium student opportunity portal

## Stack
Next.js 16, React 19, TypeScript and Supabase.

## Features
- Public scholarship, technology, study visa and jobs categories.
- Admin-managed dynamic categories; new categories appear in the public navigation and homepage.
- One article can be assigned to multiple categories.
- Admin sign-in uses Supabase Auth `app_metadata.role = admin`.
- Draft/published workflow, article editor, search and responsive premium styling.

## Setup
1. Install Node.js 20.9+.
2. Run `npm install`.
3. Copy `.env.example` to `.env.local` and fill in your Supabase project URL and publishable/anon key.
4. In Supabase Dashboard → SQL Editor, run the complete `supabase/schema.sql` file. It creates the categories table, adds the multi-category array, seeds Scholarships, Tech Awareness, Study Visas and Jobs, and configures RLS policies. It also removes the old fixed-category constraint so new categories can be used.
5. Create your admin user in Supabase Authentication → Users. Then run the commented `update auth.users ...` statement at the bottom of `supabase/schema.sql`, replacing the email with your admin email.
6. Run `npm run dev` and open `http://localhost:3000`.

## Admin
Open `/admin`, sign in using the Supabase user that has the admin role, then:
- Use **Categories** to create a category. It becomes available on the public site.
- Use **New article** to create a post.
- Select multiple category checkboxes to show the same post in multiple category pages.
- Set status to Published to make the post public.

## Deployment
Add the same `NEXT_PUBLIC_SUPABASE_URL` and `NEXT_PUBLIC_SUPABASE_ANON_KEY` environment variables to your hosting provider (for example Vercel), then deploy. After running the SQL migration on the connected Supabase project, newly published posts and categories load from Supabase.

## Security notes
Never put a Supabase service-role key in a `NEXT_PUBLIC_` variable or in browser code. Public visitors can read published articles and categories. Only authenticated users whose Supabase app metadata role is `admin` can manage records under the included RLS policies.
