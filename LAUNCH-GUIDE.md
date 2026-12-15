# Opportunity Hub SA — launch checklist

## What this release is
This is a mobile-friendly, installable web-app prototype. Search, filters, bookmarks, profile fields, enquiries and user-created listings work in the current browser using local storage. They do not sync to other people or devices. The included sample listings are fictional demonstrations. Do not use this release to collect real applicant data or advertise sample listings as vacancies.

## A. Test on your computer first
1. Extract `opportunity-hub-sa-mvp.zip` into a folder.
2. Open `index.html` in Chrome, Edge or Firefox.
3. Test search, category filters, save, profile, enquiry and post-listing flows.
4. Refresh the page and confirm local demo data remains in that browser.
5. Check the layout at a narrow mobile width using your browser's device toolbar.

## B. Publish a public demo (GitHub + Cloudflare Pages)
1. Create/sign in to GitHub at https://github.com/.
2. Create a new repository named `opportunity-hub-sa`. For the simplest first upload, choose Public and do not add a README, licence or `.gitignore` (the app files already exist).
3. Open the repository, choose **Add file → Upload files**, and upload the *contents* of the extracted `opportunity-hub-sa` folder. Ensure `index.html` is at the repository root, alongside `manifest.webmanifest` and `sw.js`.
4. Commit the upload to the `main` branch.
5. Create/sign in to Cloudflare at https://dash.cloudflare.com/.
6. Open **Workers & Pages** and choose to create a Pages project / import an existing Git repository. Connect GitHub and select `opportunity-hub-sa`.
7. For this plain HTML site, use the `main` production branch, no framework preset, no build command (or `exit 0` if required), and `/` as the build output directory. Deploy.
8. Open the generated `*.pages.dev` address on your computer and Android phone. Test the main flows again.
9. On Android Chrome, open the site menu and choose **Install app** or **Add to Home screen** if offered.

Cloudflare's current docs note that new Git-connected projects may be directed to Workers Builds. If the dashboard offers Workers instead of Pages, use its static-assets flow and follow the current Cloudflare instructions. Do not choose Direct Upload if you want to use the Git integration later; Cloudflare says those project modes cannot be switched in place.

## C. Create the shared backend (separate phase)
1. Create a Supabase project at https://supabase.com/ and save the database password securely.
2. Open the project's SQL Editor and run `supabase-schema.sql`.
3. Configure email authentication and the site's allowed redirect URLs in Supabase Auth.
4. The current front end is not yet connected to Supabase. Do not paste keys into the app until the authentication, database calls and access policies have been implemented and tested.
5. A browser app may use only the Supabase publishable/anon key with correct Row Level Security. Never put a service-role/secret key in browser code, GitHub, screenshots or public chats.
6. Before real use, implement employer and administrator roles, approval/moderation, employer-only access to applications, reporting/takedown, account deletion, privacy notices and tested RLS policies.

## D. Before inviting real users
- Replace all sample/demo records with genuine, permissioned listings and clearly label the source and closing date.
- Verify employer identity and contact details before approving adverts.
- Provide report-listing and takedown processes, plus a support contact.
- Warn applicants not to pay to apply, share OTPs, or send banking credentials.
- Publish terms and a privacy notice; collect the minimum personal information needed and set retention/deletion rules consistent with POPIA.
- Test with separate job-seeker, employer and admin accounts. Confirm one user cannot read or change another user's profile or applications.
- Have a qualified person review security, POPIA compliance and operational readiness before handling real CVs or applications.

## Cost note
GitHub, Cloudflare and Supabase offer free tiers, but quotas, pausing rules and product terms can change. Free tier does not mean unlimited use or guaranteed uptime. A custom domain, email delivery at scale, monitoring and higher traffic may later cost money.
