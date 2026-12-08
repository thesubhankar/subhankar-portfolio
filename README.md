<div align="center">

# ⚡ Subhankar Giri — Data Science & Analytics Portfolio + Admin Studio

<p align="center">
  <b>Interactive Jupyter Notebook-Inspired Portfolio &amp; Full-Stack Admin Studio</b><br/>
  Built with Vanilla HTML/CSS/JS, 3D Liquid Glass UI, Flask API, and PostgreSQL Persistence.
</p>

[![Live Portfolio](https://img.shields.io/badge/▶_Live_Portfolio-thesubhankarx.onrender.com-00F2FE?style=for-the-badge&logo=render&logoColor=041226)](https://thesubhankarx.onrender.com/)
[![GitHub Repo](https://img.shields.io/badge/GitHub-subhankar--portfolio-FF2D95?style=for-the-badge&logo=github&logoColor=fff)](https://github.com/thesubhankar/subhankar-portfolio)

</div>

---

## 📂 Production Repository Structure

```text
├── index.html                  # Main Jupyter-style interactive portfolio
├── style.css                   # 3D Liquid Glass & Light/Dark theme styles
├── script.js                   # Dynamic portfolio sync, 3D laptop showcase & heatmap
├── config.js                   # Client EmailJS configuration
├── admin.html                  # Admin Studio authentication & management UI
├── admin.css                   # Admin Studio styling & responsive layout
├── admin.js                    # Real-time CRUD, asset upload & sync engine
├── server.py                   # Flask + Gunicorn API & static server
├── database/schema.sql         # PostgreSQL schema & initial seed data
├── assets/                     # Optimized icons, profile photo, project slides & resume PDF
├── .github/workflows/          # Render keep-alive workflow
├── Procfile                    # Gunicorn production entrypoint
└── requirements.txt            # Python runtime dependencies
```

## ✨ Highlights

- **Interactive Notebook Layout (`portfolio.ipynb`)**: Sidebar navigation across Home, About, Skills, Projects, Certifications, Education, Experience, Achievements, GitHub Analytics, Resume/CV, and Contact.
- **3D Liquid Glass & Dual Themes**: Smooth 120Hz scrolling with Dark Mode & Light Mode support across both Portfolio and Admin Studio.
- **Live Admin Studio (`/admin`)**: Authenticated dashboard to manage Projects, Certificates, Skills & SVG Brand Logos, Education, Experience, and Resume PDFs with PostgreSQL + SQL fallback sync.

## 🚀 Local Setup

```bash
pip install -r requirements.txt
python server.py
```

---

<div align="center">
<sub>Designed &amp; Engineered by <b>Subhankar Giri</b> · © 2026</sub>
</div>
