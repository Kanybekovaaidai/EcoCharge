EcoCharge — static site (English)

Structure:
- index.html — Home
- about.html — About
- products.html — Products
- contact.html — Contact (form integrated with Formspree by default)
- news.html — News
- styles.css — styles
- scripts.js — minimal client logic


# EcoCharge

This repository contains the static website for EcoCharge (single-page HTML site).

How to push to GitHub:

1. Create a new repository on GitHub (use your browser at https://github.com/new). Do NOT initialize with a README.
2. In PowerShell run:

	cd C:\Users\HP\Desktop\EcoCharge\site
	git remote add origin https://github.com/<your-username>/<repo-name>.git
	git branch -M main
	git push -u origin main

If you prefer using GitHub CLI (recommended):

	gh repo create <repo-name> --public --source=. --remote=origin --push

Replace <your-username> and <repo-name> with your values.

If you need me to create the remote for you, provide a repository URL or install and authenticate GitHub CLI on your machine and I can proceed.

Next steps:
...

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

Publish to GitHub:
1. Create a new repository on GitHub (e.g., https://github.com/new) named `ecocharge-site` (or your preferred name).
2. In PowerShell run the following from the `site` folder (replace YOUR_USERNAME and REPO_NAME):

	git remote add origin https://github.com/YOUR_USERNAME/REPO_NAME.git
	git branch -M main
	git push -u origin main

If you prefer to create the repo via GitHub CLI, install `gh` and run:

	gh repo create YOUR_USERNAME/REPO_NAME --public --source=.

Note: if your local branch is `master`, use `git push -u origin master` or rename it to `main` as shown above.
