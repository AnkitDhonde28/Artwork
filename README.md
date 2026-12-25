# Prachi's Art Studio

Responsive React + Vite portfolio with a filtered artwork gallery, artist introduction, custom commissions, contact links and a private artist admin area at `/#admin`.

## Run locally
1. Install Node.js 18+.
2. Run `npm install` in this folder.
3. Copy `.env.example` to `.env` and fill in the values.
4. Run `npm run dev` and open the local URL printed by Vite.

## Enable artist uploads with Supabase
1. Create a Supabase project.
2. Copy the Project URL and anon/public key from Project Settings → API into `VITE_SUPABASE_URL` and `VITE_SUPABASE_ANON_KEY` in `.env`.
3. Run `supabase-schema.sql` in Supabase SQL Editor.
4. In Authentication → Users, create Prachi's login. Keep public sign-ups disabled.
5. WhatsApp is preconfigured to `918421898369` (Prachi's supplied number). You can override it with `VITE_WHATSAPP_NUMBER` if needed.
6. Set `VITE_CONTACT_EMAIL` to Prachi's enquiry email address (still needed to activate the email contact link).
7. Instagram is preconfigured as `https://www.instagram.com/prachi_s_art/`; override with `VITE_INSTAGRAM_URL` if needed.
8. Restart the dev server, visit `/#admin`, and sign in.

Never put a Supabase service-role key in frontend code. The anon key is intended for browser use. Keep public sign-ups disabled and create only the artist login; policies allow authenticated users to manage gallery content.

## Deploy
Push to GitHub and import into Vercel or Netlify. Build command: `npm run build`; output folder: `dist`. Add the same `VITE_...` environment variables to the hosting project. Deploy, then connect a domain purchased from a registrar.

Domain ideas to check (availability not verified): `prachisartstudio.com`, `theartisticprachi.com`, `prachiart.in`.

## Starter artwork
The `public/artworks` images are crops from the Instagram grid screenshot supplied for this design. Replace them with the original full-resolution photographs before launch. They are temporary previews, not final-quality portfolio originals.

## Contact form
The enquiry form opens WhatsApp with a prefilled message when `VITE_WHATSAPP_NUMBER` is set; otherwise it uses the configured email address. Add both before launch. Instagram is initially linked to `@prachi_s_art` based on the supplied screenshot.

## Artwork image display layouts
The admin upload form now includes a Website image layout selector: original ratio (recommended), portrait 9:16, portrait 4:5, square 1:1, landscape 4:3, and wide 16:9. The public gallery preserves the full image rather than cropping it. For an existing Supabase project, run `supabase-display-ratio-migration.sql` once in the Supabase SQL Editor before publishing with the new code.
