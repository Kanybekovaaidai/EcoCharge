EcoCharge — static site (English version)

Files created (English):
- index_en.html — Home
- about_en.html — About
- products_en.html — Products
- contact_en.html — Contact (form with local validation)
- news_en.html — News

Shared assets:
- styles.css — styles used by both Russian and English pages
- scripts.js — minimal client logic (form validation)

How to run locally:
1. Open `index_en.html` in a browser or serve the `site` folder with a simple HTTP server.

Example command (PowerShell):
python -m http.server 8000; Start-Process http://localhost:8000/site/index_en.html

Next steps:
- Replace placeholders with real images/videos.
- Add Open Graph metadata and translations for metadata.
- Hook contact form to a server or integrate email service.
