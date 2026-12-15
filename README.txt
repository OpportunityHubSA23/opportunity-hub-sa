OPPORTUNITY HUB SA — MOBILE WEB APP STARTER

FILES
- index.html: responsive mobile-first app prototype
- manifest.webmanifest + sw.js: installable/offline-capable PWA shell
- supabase-schema.sql: starter schema for a future shared backend
- LAUNCH-GUIDE.md: computer, GitHub, Cloudflare and Supabase setup steps

QUICK TEST
1. Extract the ZIP.
2. Open index.html in a modern browser.
3. Try search, filters, bookmarks, profile, enquiries and posting a listing.

IMPORTANT
This release is a working front-end prototype, not yet a live multi-user marketplace. It saves demo information in the current browser's local storage. Listings do not sync to other people or devices; no employer is contacted; sample listings are fictional. Do not collect real CVs, ID numbers, banking information or passwords in this version.

PUBLIC DEMO
Follow LAUNCH-GUIDE.md to upload the folder to GitHub and deploy it on Cloudflare. Make sure index.html is at the repository root.

SHARED BACKEND
The Supabase SQL file is only a starter database schema. The front end is not connected to it yet. Authentication, role management, moderation, employer access to applications and tested Row Level Security must be implemented before accepting real users or applications. Never expose a Supabase service-role key in browser code.

SAFETY
Before public real-world use, verify employers, moderate listings, add report/takedown flows, privacy and terms pages, support contact, account deletion and POPIA-aligned data handling. Warn users never to pay to apply or share OTP/banking details.
