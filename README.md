# Sohail Cleaning Services

Marketing site + booking dashboard for a water-tank and deep-cleaning business serving Kadapa, Andhra Pradesh.

**Live:** https://sohail8675.github.io/cleanin-services/
*(formerly branded "DUST Out")*

---

## What it is

A static site — plain HTML, CSS and JavaScript, no build step and no server. Bookings are stored in the browser's `localStorage`, so the customer, admin and partner views share data **within one browser only**.

## Pages

| Section id | Page | Notes |
|---|---|---|
| `#home` | Home | Hero, stats, most-booked services, how it works, testimonials, CTA |
| `#about` | About | Company story and certifications |
| `#services` | Services | Cards generated from `servicesData` in `script.js` |
| `#service-detail` | Service detail | Filled in by JS when a card is clicked |
| `#equipment` | Equipment | High-pressure jet, sludge vacuum, UV-C |
| `#pricing` | Pricing | Generated from `servicesData`, savings computed from price/old-price |
| `#gallery` | Gallery | Tiles with captions and a lightbox (Esc closes) |
| `#faq` | FAQ | Accordion |
| `#contact` | Contact | Cards + message form that opens WhatsApp prefilled |
| `#booking` | Booking | Form with service picker, tank capacity, date, time slot |
| `#booking-preview` | Booking summary | Review before confirming |
| `#admin-panel` | Admin | Stats, search/filter, assign partner, billing, CSV export |
| `#partner-panel` | Partner | Job cards, earnings, cash vs online, completion flow |

Navigation is client-side: `router('page-id')` toggles `.page-section.active`.

## Files

```
index.html      all pages/markup + modals
style.css       original light stylesheet (kept as fallback)
theme.css       dark "Midnight Teal" design layer — loaded after style.css
script.js       router, booking, admin + partner dashboards, gallery, pricing
logo-sohail.png            logo used in the navbar (white chip)
hero-technician.png        hero photo (no branding on uniform)
img1.png / img2.png        service + before/after photos
```

`theme.css` overrides the legacy stylesheet rather than replacing it, so any component that isn't restyled still falls back to working light styles.

## Run locally

```bash
python3 -m http.server 8000
# open http://localhost:8000
```

## Deploying

The live site is served by GitHub Pages from **`main`**.

```bash
./ship.sh "what you changed"
```

That commits, syncs with `main`, pushes the branch, opens (or reuses) the pull request, merges it into `main`, and prints the Pages build status.

Because the site comes from `main`, **nothing appears live until the pull request is merged** — pushing a branch alone changes nothing on the live site.

## Things still to fill in

- Phone / email / address: currently `+91 96522 29160`, `info@cleaninservices.com`, "Kadapa & nearby areas"
- The website line inside the WhatsApp bill says `www.sohailcleaningservices.in`
- Social links in the footer are `#` placeholders
- Admin and partner logins have no password (client-side only)

## Notes

- `localStorage` key is `DUST_Out_bookings`. It was deliberately **not** renamed during the rebrand so existing bookings were not lost.
- `style.css.css` is an unused early copy of the stylesheet and can be deleted.
