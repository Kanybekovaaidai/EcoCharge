EcoCharge — static site (English)

Structure:
- index.html — Home
- about.html — About
- products.html — Products
- contact.html — Contact (form integrated with Formspree by default)
- news.html — News
- styles.css — styles
- scripts.js — minimal client logic

Run locally:
1. Open `index.html` in a browser OR serve the `site` folder with a simple HTTP server.

Example (PowerShell):
python -m http.server 8000; Start-Process http://localhost:8000/site/

Contact form (Formspree):
- The contact form action uses a Formspree placeholder: `https://formspree.io/f/your_form_id`.
- To enable submissions, create a free Formspree form at https://formspree.io/ and replace `your_form_id` with the provided ID.
- The site uses `fetch()` to submit the form and show a success/error message without leaving the page.

SEO & Open Graph:
- Each page includes basic meta description, keywords, canonical URL, and Open Graph/Twitter Card tags.
- Replace `https://example.com` and `https://example.com/assets/...` image URLs with your real domain and share images.

Next steps:
- Replace placeholder images/video with production assets.
- Replace the Formspree ID with your real form ID or wire the form to another service (Netlify Forms, Formcarry, custom backend).
- Add analytics and more detailed SEO schema (JSON-LD) if needed.
