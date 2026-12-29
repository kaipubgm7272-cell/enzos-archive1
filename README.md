# ENZOS ARCHIVE Marketplace — starter implementation

A colorful premium React + Vite marketplace starter with:
- Public customer storefront
- Category filters and search
- Affiliate product outbound links
- Own-product demo bag
- Separate `/archive-control` admin login route
- Supabase Auth integration
- Supabase product table and Row Level Security SQL
- Responsive layouts and Framer Motion interactions

## Run locally
1. Install Node.js (18+ recommended).
2. Copy `.env.example` to `.env`.
3. Add your Supabase project URL and anon/publishable key.
4. Run `npm install`
5. Run `npm run dev`

## Deploy to Netlify
- Build command: `npm run build`
- Publish directory: `dist`
- Add the two VITE_SUPABASE_* environment variables in Netlify site environment settings.
- Deploy the site.

## Supabase setup
1. Create a Supabase project.
2. Run `supabase/schema.sql` in SQL Editor.
3. Enable Email/Password auth and create your administrator user.
4. Assign `app_metadata.role = admin` to that user through a trusted admin method / Supabase Dashboard. Do not use user-editable metadata.
5. Set environment variables in `.env` locally and in Netlify.

## Important production gaps
This is a functional storefront/admin foundation, not a production checkout system.
- Replace all `example.com` affiliate URLs with your own approved affiliate links.
- Add real product images and descriptions.
- Configure admin role in Supabase before using admin features.
- Add server-side checkout/order/payment integration before accepting customer payments.
- Add shipping, returns, privacy, terms, tax/GST and customer support pages.
- Add server-side validation, image upload storage and audit logging before launch.
- Affiliate buttons currently open external partner links; affiliate commission and order reporting depend on partner platform tracking.
- Demo cart is not a real checkout and does not collect payment.
