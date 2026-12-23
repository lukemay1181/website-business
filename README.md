# Website Business
A clean, single-user private CRM for Luke's freelance web-development work.

## Setup
1. Create a **separate** Supabase project (avoid modifying the Project365 database).
2. In the SQL Editor, run schema.sql **once**. It creates a table with owner-only row-level security and grants no access to anonymous requests.
3. In Authentication → Users, create/confirm your own email user with a strong password. Disable public signups in the Auth configuration. Never put a password in the repo.
4. Set config.js to the project URL and **publishable** API key. Never use a secret or service_role key here.
5. In GitHub, create the repository with a README, upload these files (or commit them), then enable GitHub Pages from the main branch, root folder. Only code is stored in GitHub. Business records are stored in Supabase behind authentication and RLS. The login page and code are publicly viewable on a free public Pages repo.
6. Sign in and verify that you can create, edit and delete a test record. Verify anonymous access is denied. Do not enter sensitive customer data until those checks are complete.

## Features
- Leads, filters, contact details and consent/opt-out tracking
- Linked outreach history, project/demo records, and maintenance requests
- Domain and subscription renewals; monthly recurring revenue
- Invoices and actual payments, fees, expenses and cash profit before tax
- Manual payment tracking; **no live Stripe API integration**
- CSV exports from each list and a JSON backup from Settings
- Responsive desktop and phone interface

Do not store payment card numbers, passwords, private API keys or unnecessary contact details. Keep downloaded backups private. The dashboard is not accounting software, and payments are recorded manually, rather than automatically pulled from Stripe.

## Development
npm ci
npm run build

The build produces vendor.js from a pinned Supabase SDK. The application uses native HTML/CSS/JS and does not require a server for the frontend. Use a local web server for development, rather than opening via file://. Files included in source control contain no customer records.
