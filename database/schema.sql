-- =============================================================================
-- Subhankar Giri — Portfolio & Data Science Studio
-- Neon Serverless PostgreSQL All-in-One Database Dump & Schema
-- Version: 2.0.0
-- Compatible with: Neon PostgreSQL, Supabase, Render Postgres, PostgreSQL 14+
-- 
-- How to Use:
-- 1. Open Neon Console (https://neon.tech) -> Go to "SQL Editor".
-- 2. Paste this entire file into the editor.
-- 3. Click "Run" (or Ctrl + Enter).
-- 4. Done! All 9 tables and 100% of your data will be created and populated instantly.
-- =============================================================================

CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- -----------------------------------------------------------------------------
-- 1. Table Definitions (DDL)
-- -----------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS projects (
    id VARCHAR(64) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category_badge VARCHAR(128) NOT NULL DEFAULT 'DATA SCIENCE',
    category_tag VARCHAR(255) NOT NULL DEFAULT 'data-science',
    description TEXT,
    code_url TEXT,
    demo_url TEXT,
    skills JSONB NOT NULL DEFAULT '[]'::jsonb,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_projects_sort_order ON projects(sort_order);

CREATE TABLE IF NOT EXISTS project_slides (
    id SERIAL PRIMARY KEY,
    project_id VARCHAR(64) NOT NULL REFERENCES projects(id) ON DELETE CASCADE ON UPDATE CASCADE,
    webp TEXT NOT NULL,
    alt TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_project_slides_pid ON project_slides(project_id);
CREATE INDEX IF NOT EXISTS idx_project_slides_sort ON project_slides(project_id, sort_order);

CREATE TABLE IF NOT EXISTS certificates (
    id VARCHAR(64) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    issuer VARCHAR(255) NOT NULL,
    date VARCHAR(64) NOT NULL DEFAULT '2024',
    category VARCHAR(128) NOT NULL DEFAULT 'Data Science',
    credential_url TEXT,
    verify_url TEXT,
    description TEXT,
    image TEXT,
    icon_key VARCHAR(64) NOT NULL DEFAULT 'medal',
    icon_color VARCHAR(64) NOT NULL DEFAULT 'cyan',
    color VARCHAR(64) NOT NULL DEFAULT 'cyan',
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_certificates_sort_order ON certificates(sort_order);

CREATE TABLE IF NOT EXISTS skill_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(128) UNIQUE NOT NULL,
    badge VARCHAR(32) NOT NULL DEFAULT '85%',
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_skill_categories_sort_order ON skill_categories(sort_order);

CREATE TABLE IF NOT EXISTS skill_items (
    id SERIAL PRIMARY KEY,
    category_name VARCHAR(128) NOT NULL REFERENCES skill_categories(name) ON DELETE CASCADE ON UPDATE CASCADE,
    name VARCHAR(128) NOT NULL,
    key VARCHAR(128) NOT NULL,
    svg TEXT NOT NULL,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_skill_items_cname ON skill_items(category_name);

CREATE TABLE IF NOT EXISTS education (
    id VARCHAR(64) PRIMARY KEY,
    degree VARCHAR(255) NOT NULL,
    institution VARCHAR(255) NOT NULL,
    timeline VARCHAR(128) NOT NULL,
    status VARCHAR(128) NOT NULL DEFAULT 'Completed',
    grade VARCHAR(128),
    color VARCHAR(64) NOT NULL DEFAULT 'cyan',
    details TEXT,
    link TEXT,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_education_sort_order ON education(sort_order);

-- -------------------------------------------------------------------------
-- 8. EXPERIENCES TABLE
-- -------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS experiences (
    id VARCHAR(100) PRIMARY KEY,
    role VARCHAR(255) NOT NULL,
    company VARCHAR(255) NOT NULL,
    duration VARCHAR(100) NOT NULL,
    icon VARCHAR(50) DEFAULT 'briefcase',
    color VARCHAR(50) DEFAULT 'cyan',
    bullets JSONB DEFAULT '[]'::jsonb,
    sort_order INT DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS resumes (
    id VARCHAR(64) PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    file_name VARCHAR(255) NOT NULL,
    file_path TEXT NOT NULL,
    file_size VARCHAR(64),
    uploaded_at VARCHAR(128),
    is_active BOOLEAN NOT NULL DEFAULT FALSE,
    drive_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS site_settings (
    key VARCHAR(128) PRIMARY KEY,
    value TEXT NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS portfolio_state (
    id VARCHAR(64) PRIMARY KEY,
    data JSONB NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS uploaded_files (
    file_path TEXT PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    mime_type VARCHAR(128) NOT NULL,
    file_data TEXT NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX IF NOT EXISTS idx_uploaded_files_path ON uploaded_files(file_path);

-- -----------------------------------------------------------------------------
-- 2. Data Insertion & Synchronization (DML)
-- -----------------------------------------------------------------------------

-- A. Projects Data
INSERT INTO projects (id, title, category_badge, category_tag, description, code_url, demo_url, skills, sort_order)
VALUES ('thiranex', 'Thiranex Data Science Unified Portal', 'DATA SCIENCE', 'data-science ai ml python', 'An interactive 4-in-1 full-stack Data Science web application covering automated data cleaning, predictive ML modeling, statistical workforce EDA, and an enterprise customer churn AI simulator with financial ROI optimization.', 'https://github.com/thesubhankar', 'https://thiranex-internship-njtpmctjcmcphu6hywitxa.streamlit.app/', '["Python", "Streamlit", "Pandas", "NumPy", "Scikit-learn", "Matplotlib", "Seaborn", "GitHub"]'::jsonb, 0)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category_badge = EXCLUDED.category_badge,
    category_tag = EXCLUDED.category_tag,
    description = EXCLUDED.description,
    code_url = EXCLUDED.code_url,
    demo_url = EXCLUDED.demo_url,
    skills = EXCLUDED.skills,
    sort_order = EXCLUDED.sort_order;

DELETE FROM project_slides WHERE project_id = 'thiranex';
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('thiranex', 'assets/uploads/projects/thrianex image/thumblain.webp', 'Thiranex Data Science Unified Portal Overview', 0);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('thiranex', 'assets/uploads/projects/thrianex image/task1_data_cleaning.webp', 'Automated Data Cleaning & Imputation Pipeline', 1);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('thiranex', 'assets/uploads/projects/thrianex image/task2_store_sales_ml.webp', 'Store Sales Predictive Forecasting Engine', 2);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('thiranex', 'assets/uploads/projects/thrianex image/task3_workforce_eda.webp', 'Statistical Workforce Analytics & EDA Module', 3);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('thiranex', 'assets/uploads/projects/thrianex image/task4_retail_churn_ai.webp', 'Enterprise Customer Churn AI Simulator', 4);
INSERT INTO projects (id, title, category_badge, category_tag, description, code_url, demo_url, skills, sort_order)
VALUES ('student', 'Student Management System', 'PYTHON / APPLICATION', 'python ai', 'A comprehensive desktop & web application for educational institutions featuring student records management, fee tracking, academic analytics, and automated reporting.', 'https://github.com/thesubhankar', 'https://share.streamlit.io/user/thesubhankar', '["Python", "Tkinter", "SQLite", "ReportLab", "Pandas"]'::jsonb, 1)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category_badge = EXCLUDED.category_badge,
    category_tag = EXCLUDED.category_tag,
    description = EXCLUDED.description,
    code_url = EXCLUDED.code_url,
    demo_url = EXCLUDED.demo_url,
    skills = EXCLUDED.skills,
    sort_order = EXCLUDED.sort_order;

DELETE FROM project_slides WHERE project_id = 'student';
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('student', 'assets/uploads/projects/employee/emp_slide1.webp', 'Student Management System Overview & Student Directory', 0);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('student', 'assets/uploads/projects/employee/emp_slide2.webp', 'Student Enrollment Analytics & SQLite Relational Backend', 1);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('student', 'assets/uploads/projects/employee/emp_slide3.webp', 'Student Digital ID Card Generation & Tkinter GUI', 2);
INSERT INTO projects (id, title, category_badge, category_tag, description, code_url, demo_url, skills, sort_order)
VALUES ('movie', 'Movie Recommendation System', 'AI & MACHINE LEARNING', 'ai ml python', 'An end-to-end Machine Learning recommendation engine utilizing Content-Based filtering with Cosine Similarity and CountVectorizer on a 5000+ TMDB movie database.', 'https://github.com/thesubhankar', 'https://share.streamlit.io/user/thesubhankar', '["Python", "Machine Learning", "Scikit-learn", "Streamlit", "Pandas", "NLP"]'::jsonb, 2)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category_badge = EXCLUDED.category_badge,
    category_tag = EXCLUDED.category_tag,
    description = EXCLUDED.description,
    code_url = EXCLUDED.code_url,
    demo_url = EXCLUDED.demo_url,
    skills = EXCLUDED.skills,
    sort_order = EXCLUDED.sort_order;

DELETE FROM project_slides WHERE project_id = 'movie';
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('movie', 'assets/uploads/projects/movie/movie_slide1.webp', 'TMDB Movie Recommendation UI & Search', 0);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('movie', 'assets/uploads/projects/movie/movie_slide2.webp', 'Cosine Similarity Vector Space Matrix & Model Pipeline', 1);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('movie', 'assets/uploads/projects/movie/movie_slide3.webp', 'High-Accuracy Similarity Rank Recommendations with Posters', 2);
INSERT INTO projects (id, title, category_badge, category_tag, description, code_url, demo_url, skills, sort_order)
VALUES ('logistics', 'Logistics Operations Telematics', 'DATA ANALYSIS & TELEMATICS', 'data-analysis bi', 'Interactive fleet telematics analytical reporting dashboard monitoring delivery delays, idle times, fuel efficiency anomalies, and transit bottlenecks across routes.', 'https://github.com/thesubhankar', 'https://share.streamlit.io/user/thesubhankar', '["Python", "Power BI", "Pandas", "Seaborn", "SQL", "EDA"]'::jsonb, 3)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category_badge = EXCLUDED.category_badge,
    category_tag = EXCLUDED.category_tag,
    description = EXCLUDED.description,
    code_url = EXCLUDED.code_url,
    demo_url = EXCLUDED.demo_url,
    skills = EXCLUDED.skills,
    sort_order = EXCLUDED.sort_order;

DELETE FROM project_slides WHERE project_id = 'logistics';
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('logistics', 'assets/uploads/projects/logistics/logistics_slide1.webp', 'Fleet Telematics KPI Dashboard Overview', 0);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('logistics', 'assets/uploads/projects/logistics/logistics_slide2.webp', 'Route Delay Analysis & Idle Time Hotspot Heatmaps', 1);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('logistics', 'assets/uploads/projects/logistics/logistics_slide3.webp', 'Executive Logistics Cost Optimization Report', 2);
INSERT INTO projects (id, title, category_badge, category_tag, description, code_url, demo_url, skills, sort_order)
VALUES ('supply', 'Supply Chain Inventory Analytics', 'DATA ANALYSIS & FORECASTING', 'data-analysis bi', 'Data analytics pipeline for supply chain inventory balancing, stockout avoidance, order frequency tracking, and multi-tier warehouse replenishment forecasting.', 'https://github.com/thesubhankar', 'https://share.streamlit.io/user/thesubhankar', '["Python", "SQL", "Tableau", "Pandas", "NumPy", "EDA"]'::jsonb, 4)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    category_badge = EXCLUDED.category_badge,
    category_tag = EXCLUDED.category_tag,
    description = EXCLUDED.description,
    code_url = EXCLUDED.code_url,
    demo_url = EXCLUDED.demo_url,
    skills = EXCLUDED.skills,
    sort_order = EXCLUDED.sort_order;

DELETE FROM project_slides WHERE project_id = 'supply';
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('supply', 'assets/uploads/projects/supplychain/supply_slide1.webp', 'Supply Chain Inventory Turnover & Stockout Dashboard', 0);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('supply', 'assets/uploads/projects/supplychain/supply_slide2.webp', 'Safety Stock Threshold Optimization & Lead Time Variance', 1);
INSERT INTO project_slides (project_id, webp, alt, sort_order) VALUES ('supply', 'assets/uploads/projects/supplychain/supply_slide3.webp', 'Multi-tier Warehouse Demand Forecast Pipeline', 2);

-- B. Certificates Data
INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-1', 'Full Stack Data Science & AIML', 'PythonSoft LLP', '2024', 'Data Science', 'https://drive.google.com/file/d/1cl2VigQ5hxvn8Rvf95aB_rDKcxp-DC7W/view?usp=drive_link', 'https://drive.google.com/file/d/1cl2VigQ5hxvn8Rvf95aB_rDKcxp-DC7W/view?usp=drive_link', 'Successfully completed Full Stack Data Science & AIML training, including data science, data analysis, machine learning, and AI/ML concepts. Completed end-to-end industry project.', NULL, 'medal', 'cyan', 'cyan', 0)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-2', '30 Days Python Micro Course', 'SkillCourse', '2023', 'Programming', 'https://drive.google.com/file/d/1_8l84tbuG8lmW_nmikiv928YXy97ercc/view?usp=drive_link', 'https://drive.google.com/file/d/1_8l84tbuG8lmW_nmikiv928YXy97ercc/view?usp=drive_link', 'Comprehensive 30-day intensive program mastering Python core fundamentals, object-oriented programming (OOP), data structures, scripting, algorithms, and real-world implementation.', NULL, 'medal', 'blue', 'cyan', 1)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-3', 'SQL for Data Analysis', 'Udacity', '2023', 'Databases', 'https://github.com/thesubhankar', 'https://github.com/thesubhankar', 'Detailed learning of relational database structures, schema validation, window functions, CTEs, subqueries, and database performance optimization.', NULL, 'medal', 'blue', 'cyan', 2)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-4', 'Power BI Desktop Complete', 'Udemy', '2023', 'Visualization', 'https://github.com/thesubhankar', 'https://github.com/thesubhankar', 'Proficient modeling of DAX variables, star-schemas, cleaning processes in Power Query, and formatting premium UX analytics report dashboards.', NULL, 'medal', 'orange', 'cyan', 3)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-5', 'Microsoft Excel: Data Analytics & Modeling', 'Microsoft / Macquarie', '2023', 'Analytics', 'https://github.com/thesubhankar', 'https://github.com/thesubhankar', 'Advanced data analysis, complex business modeling with XLOOKUP &amp; INDEX/MATCH, PivotTables, Power Query transformation, and automated interactive executive reporting.', NULL, 'medal', 'green', 'cyan', 4)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-6', 'Deep Learning & Neural Networks', 'Coursera / DeepLearning.AI', '2024', 'AI & ML', 'https://github.com/thesubhankar', 'https://github.com/thesubhankar', 'Built neural network architectures, optimization algorithms, hyperparameter tuning, PyTorch implementations, and computer vision models.', NULL, 'medal', 'purple', 'cyan', 5)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-7', 'Encoder-Decoder Architecture', 'SimpliLearn / Google Cloud', '2024', 'AI & ML', 'https://drive.google.com/file/d/1PQYTXUosc0CQCNKmF9qnaavIedDubfzz/view?usp=drive_link', 'https://drive.google.com/file/d/1PQYTXUosc0CQCNKmF9qnaavIedDubfzz/view?usp=drive_link', 'Gained foundational knowledge of sequence-to-sequence models and their applications in Natural Language Processing (NLP) and modern deep learning.', NULL, 'medal', 'cyan', 'cyan', 6)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-8', 'Introduction to Generative AI', 'Coursera / Google Cloud', '2024', 'GenAI', 'https://drive.google.com/file/d/1BpAuz2XJxlBwAC32AYEE06Y6eAdSgT-x/view?usp=drive_link', 'https://www.coursera.org/account/accomplishments/verify/DEFVJX3WOXGL', 'Foundation in Generative AI, Large Language Models (LLMs), attention mechanisms, and applied machine learning techniques for enterprise applications.', NULL, 'medal', 'orange', 'cyan', 7)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;

INSERT INTO certificates (id, title, issuer, date, category, credential_url, verify_url, description, image, icon_key, icon_color, color, sort_order)
VALUES ('cert-9', 'Introduction to Large Language Models (LLMs)', 'Simplilearn / Google Cloud', '2024', 'GenAI', 'https://drive.google.com/file/d/1LoNw328xcCGA0xyt9pPcDW8ZatINjU4V/view?usp=drive_link', 'https://drive.google.com/file/d/1LoNw328xcCGA0xyt9pPcDW8ZatINjU4V/view?usp=drive_link', 'Foundational knowledge of Large Language Models, Generative AI capabilities, transformer architectures, and real-world AI applications.', NULL, 'medal', 'cyan', 'cyan', 8)
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    issuer = EXCLUDED.issuer,
    date = EXCLUDED.date,
    category = EXCLUDED.category,
    credential_url = EXCLUDED.credential_url,
    verify_url = EXCLUDED.verify_url,
    description = EXCLUDED.description,
    image = EXCLUDED.image,
    icon_key = EXCLUDED.icon_key,
    icon_color = EXCLUDED.icon_color,
    color = EXCLUDED.color,
    sort_order = EXCLUDED.sort_order;


-- C. Skills Categories & Vector SVGs
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Programming', '90%', 0)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Programming';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Programming', 'Python', 'python', '<svg viewBox="0 0 128 128" width="22" height="22"><path fill="#38BDF8" d="M63.391 1.988c-4.222.02-8.252.379-11.8 1.007-10.45 1.846-12.346 5.71-12.346 12.837v9.411h24.693v3.137H29.977c-7.176 0-13.46 4.313-15.426 12.521-2.268 9.405-2.368 15.275 0 25.096 1.755 7.311 5.947 12.519 13.124 12.519h8.491V67.234c0-8.151 7.051-15.34 15.426-15.34h24.665c6.866 0 12.346-5.654 12.346-12.548V15.833c0-6.693-5.646-11.72-12.346-12.837-4.244-.706-8.645-1.027-12.866-1.008zM50.037 9.557c2.55 0 4.634 2.117 4.634 4.721 0 2.593-2.083 4.69-4.634 4.69-2.56 0-4.633-2.097-4.633-4.69-.001-2.604 2.073-4.721 4.633-4.721z" transform="translate(0 10.26)"/><path fill="#FFD43B" d="M91.682 28.38v10.966c0 8.5-7.208 15.655-15.426 15.655H51.591c-6.756 0-12.346 5.783-12.346 12.549v23.515c0 6.691 5.818 10.628 12.346 12.547 7.816 2.297 15.312 2.713 24.665 0 6.216-1.801 12.346-5.423 12.346-12.547v-9.412H63.938v-3.138h37.012c7.176 0 9.852-5.005 12.348-12.519 2.578-7.735 2.467-15.174 0-25.096-1.774-7.145-5.161-12.521-12.348-12.521h-9.268zM77.809 87.927c2.561 0 4.634 2.097 4.634 4.692 0 2.602-2.074 4.719-4.634 4.719-2.55 0-4.633-2.117-4.633-4.719 0-2.595 2.083-4.692 4.633-4.692z" transform="translate(0 10.26)"/></svg>', 0);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Data Analysis', '88%', 1)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Data Analysis';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Analysis', 'Pandas', 'pandas', '<svg viewBox="0 0 128 128" width="22" height="22"><rect width="128" height="128" rx="22" fill="#150458"/><rect x="18" y="22" width="18" height="84" rx="5" fill="#FF4A83"/><rect x="44" y="48" width="18" height="58" rx="5" fill="#E70488"/><rect x="70" y="32" width="18" height="74" rx="5" fill="#FFD43B"/><rect x="96" y="58" width="18" height="48" rx="5" fill="#00D2B4"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Analysis', 'NumPy', 'numpy', '<svg viewBox="0 0 128 128" width="22" height="22"><path fill="#4DABCF" d="M64 4l52 30v60L64 124 12 94V34z"/><path fill="#013243" d="M64 4v60l52 30V34z" opacity="0.3"/><path fill="#ffffff" d="M42 42h11v21l22-21h13v44H77V65L55 86H42z"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Analysis', 'EDA', 'eda', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><rect x="3" y="12" width="4" height="8" rx="1" fill="#22D3EE"/><rect x="9.5" y="7" width="4" height="13" rx="1" fill="#38BDF8"/><rect x="16" y="3" width="4" height="17" rx="1" fill="#A855F7"/><path d="M4 10 L11 5 L18 2" stroke="#FACC15" stroke-width="1.8" stroke-linecap="round"/></svg>', 2);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Data Visualization', '88%', 2)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Data Visualization';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Visualization', 'Matplotlib', 'matplotlib', '<svg viewBox="0 0 128 128" width="22" height="22"><path fill="#11557C" d="M64 4a60 60 0 1 0 60 60A60 60 0 0 0 64 4zm0 108a48 48 0 1 1 48-48 48 48 0 0 1-48 48z"/><path fill="#2CA02C" d="M64 16a48 48 0 0 0-48 48h48z"/><path fill="#FF7F0E" d="M64 16v48h48A48 48 0 0 0 64 16z"/><path fill="#D62728" d="M64 64H16a48 48 0 0 0 48 48z"/><path fill="#1F77B4" d="M64 64v48a48 48 0 0 0 48-48z"/><circle cx="64" cy="64" r="14" fill="#ffffff"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Visualization', 'Seaborn', 'seaborn', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><rect width="24" height="24" rx="6" fill="#0A192F"/><path d="M4 14c2.5-4 5-4 8 0s5.5 4 8 0" stroke="#00F2FE" stroke-width="2.2" stroke-linecap="round"/><path d="M4 10c2.5-4 5-4 8 0s5.5 4 8 0" stroke="#38BDF8" stroke-width="2.2" stroke-linecap="round" opacity="0.8"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Visualization', 'Power BI', 'powerbi', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><rect width="24" height="24" rx="5" fill="#1E1E1E"/><rect x="4" y="13" width="4" height="7" rx="1" fill="#F2C811"/><rect x="10" y="8" width="4" height="12" rx="1" fill="#F2C811"/><rect x="16" y="4" width="4" height="16" rx="1" fill="#F2C811"/></svg>', 2);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Data Visualization', 'Tableau', 'tableau', '<svg viewBox="0 0 24 24" width="22" height="22"><path fill="#E8762D" d="M11 2h2v4h-2zM11 18h2v4h-2zM2 11h4v2H2zM18 11h4v2h-4z"/><path fill="#5B879B" d="M5 6h2v3H5zM17 6h2v3h-2zM5 15h2v3H5zM17 15h2v3h-2z"/><path fill="#1F4570" d="M10 6h4v12h-4zM6 10h12v4H6z"/></svg>', 3);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Machine Learning', '85%', 3)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Machine Learning';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Machine Learning', 'Scikit-learn', 'scikit', '<svg viewBox="0 0 128 128" width="22" height="22"><path fill="#F89939" d="M98.18 88.13c15.63-15.62 18.23-38.36 5.8-50.78-12.43-12.42-35.17-9.82-50.8 5.8-15.63 15.62-11.11 45.48-5.8 50.78 4.29 4.29 35.17 9.82 50.8-5.8Z"/><path fill="#3499CD" d="M34.04 65.56c-9.07-9.06-22.27-10.57-29.48-3.37-7.21 7.21-5.7 20.4 3.37 29.46 9.07 9.07 26.4 6.44 29.48 3.37 2.49-2.49 5.71-20.4-3.37-29.46Z"/><ellipse cx="64" cy="64" rx="14" ry="14" fill="#FFFFFF" fill-opacity="0.95"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Machine Learning', 'Regression', 'stats', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><path d="M3 19h18" stroke="#64748B" stroke-width="1.5"/><path d="M4 16c3-1 5-11 8-11s5 10 8 11" stroke="#FACC15" stroke-width="2" stroke-linecap="round"/><circle cx="12" cy="5" r="1.8" fill="#00F2FE"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Machine Learning', 'Classification', 'eda', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><rect x="3" y="12" width="4" height="8" rx="1" fill="#22D3EE"/><rect x="9.5" y="7" width="4" height="13" rx="1" fill="#38BDF8"/><rect x="16" y="3" width="4" height="17" rx="1" fill="#A855F7"/><path d="M4 10 L11 5 L18 2" stroke="#FACC15" stroke-width="1.8" stroke-linecap="round"/></svg>', 2);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Machine Learning', 'Clustering', 'stats', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><path d="M3 19h18" stroke="#64748B" stroke-width="1.5"/><path d="M4 16c3-1 5-11 8-11s5 10 8 11" stroke="#FACC15" stroke-width="2" stroke-linecap="round"/><circle cx="12" cy="5" r="1.8" fill="#00F2FE"/></svg>', 3);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Deep Learning', '82%', 4)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Deep Learning';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deep Learning', 'TensorFlow', 'tensorflow', '<svg class="skill-brand-svg" viewBox="58 50 150 168" width="22" height="22"><polygon points="66.03 95.86 130.5 59.02 130.5 210 104.74 195.04 104.74 106.85 65.94 129.27 66.03 95.86" fill="#FFA000"/><polygon points="200.76 95.86 136.29 59.02 136.29 210 162.05 195.04 162.05 152.57 181.5 163.82 181.39 134.77 162.05 123.72 162.05 106.85 200.85 129.27 200.76 95.86" fill="#FF6F00"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deep Learning', 'Keras', 'keras', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#D00000"><rect width="24" height="24" rx="4" fill="#D00000"/><path d="M6 5h2.5v6.5L14 5h3l-6 6.8L17.5 19H14l-5.5-6.5V19H6V5z" fill="#FFFFFF"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deep Learning', 'Neural Networks', 'neural', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="#EC4899" stroke-width="1.8"><circle cx="5" cy="6" r="2.5"/><circle cx="5" cy="18" r="2.5"/><circle cx="12" cy="12" r="2.5"/><circle cx="19" cy="6" r="2.5"/><circle cx="19" cy="18" r="2.5"/><line x1="7.5" y1="6" x2="9.5" y2="12"/><line x1="7.5" y1="18" x2="9.5" y2="12"/><line x1="14.5" y1="12" x2="16.5" y2="6"/><line x1="14.5" y1="12" x2="16.5" y2="18"/></svg>', 2);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deep Learning', 'CNN', 'cnn', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none" stroke="#00F2FE" stroke-width="1.8"><rect x="3" y="3" width="18" height="18" rx="3"/><circle cx="8.5" cy="8.5" r="1.5" fill="#00F2FE"/><path d="M21 15l-5-5L5 21"/></svg>', 3);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deep Learning', 'PyTorch', 'pytorch', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#EE4C2C"><path d="M12.7 2.1a1 1 0 0 0-1.4 0L8.6 4.8a8.5 8.5 0 1 0 10.5 4.3 1 1 0 1 0-1.8.8 6.5 6.5 0 1 1-7.8-3.2l1.9-1.9a1 1 0 0 0 .3-.7zm2.3 4.9a1.5 1.5 0 1 0 1.5 1.5 1.5 1.5 0 0 0-1.5-1.5z"/></svg>', 4);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Databases', '85%', 5)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Databases';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Databases', 'SQL', 'sql', '<svg width="22" height="22" viewBox="0 0 128 128" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="sqlBrandCylinder" x1="0%" y1="0%" x2="100%" y2="0%"><stop offset="0%" stop-color="#005ba1"/><stop offset="30%" stop-color="#0071c8"/><stop offset="52%" stop-color="#0078d4"/><stop offset="100%" stop-color="#004e8c"/></linearGradient></defs><path fill="url(#sqlBrandCylinder)" d="M64 36.55c-25.17 0-45.58-7.11-45.58-16.5v87.89c0 9.03 20.06 16.36 44.94 16.5H64c25.17 0 45.58-7.11 45.58-16.5v-87.89c0 9.17-20.41 16.5-45.58 16.5z"/><path fill="#e8e8e8" d="M109.58 20.05c0 9.17-20.41 16.5-45.58 16.5s-45.58-7.11-45.58-16.5c0-9.39 20.41-16.5 45.58-16.5s45.58 7.11 45.58 16.5z"/><path fill="#50e6ff" d="M98.99 18.7c0 5.83-15.72 10.52-34.99 10.52S29.01 24.53 29.01 18.7C29.01 12.87 44.73 8.25 64 8.25s34.99 4.69 34.99 10.45z"/><path fill="#198ab3" d="M64 21.33a82.2 82.2 0 0 0-27.66 4.06A81.2 81.2 0 0 0 64 29.23a79.3 79.3 0 0 0 27.66-4.13A84.3 84.3 0 0 0 64 21.33z"/><path class="keep-white" fill="#ffffff" d="M91.734 81.066V56.891h-6.402v29.367h17.496v-5.192ZM40.961 69.191a13.064 13.064 0 0 1-3.629-2.203 3.13 3.13 0 0 1-.852-2.277 2.418 2.418 0 0 1 1.067-2.133 4.847 4.847 0 0 1 2.988-.855 11.533 11.533 0 0 1 7.11 2.062v-6.113a18.236 18.236 0 0 0-7.11-1.137 11.67 11.67 0 0 0-7.754 2.414 7.68 7.68 0 0 0-2.984 6.332c0 3.625 2.273 6.469 7.11 8.602 1.57.668 3.05 1.527 4.41 2.562a2.982 2.982 0 0 1 1.066 2.274c0 .879-.426 1.699-1.137 2.207a5.786 5.786 0 0 1-3.203.781 11.801 11.801 0 0 1-7.75-2.988v6.613a15.411 15.411 0 0 0 7.61 1.707c2.98.176 5.933-.648 8.39-2.348a7.681 7.681 0 0 0 2.348-6.468 7.458 7.458 0 0 0-1.778-4.977 17.225 17.225 0 0 0-5.902-4.055Zm37.262 11.305a16.634 16.634 0 0 0 2.347-8.957A16.509 16.509 0 0 0 78.223 64a12.87 12.87 0 0 0-4.977-5.332 14.228 14.228 0 0 0-7.113-1.852 15.015 15.015 0 0 0-7.68 1.922A13.217 13.217 0 0 0 53.262 64a17.48 17.48 0 0 0-1.848 8.105 16.06 16.06 0 0 0 1.707 7.114 12.526 12.526 0 0 0 4.906 5.261 14.679 14.679 0 0 0 7.11 2.133l6.117 7.11h8.605l-8.75-7.82a12.736 12.736 0 0 0 7.114-5.407Zm-7.114-1.777a6.673 6.673 0 0 1-5.402 2.488 6.538 6.538 0 0 1-5.406-2.559 10.842 10.842 0 0 1-2.063-7.109 10.903 10.903 0 0 1 2.063-7.113 7.104 7.104 0 0 1 5.547-2.63 6.181 6.181 0 0 1 5.336 2.63 11.533 11.533 0 0 1 1.918 7.113 10.353 10.353 0 0 1-1.993 7.18Z"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Databases', 'MySQL', 'mysql', '<svg width="22" height="22" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><path fill="#00618A" d="M117.688 98.242c-6.973-.191-12.297.461-16.852 2.379-1.293.547-3.355.559-3.566 2.18.711.746.82 1.859 1.387 2.777 1.086 1.754 2.922 4.113 4.559 5.352 1.789 1.348 3.633 2.793 5.551 3.961 3.414 2.082 7.223 3.27 10.504 5.352 1.938 1.23 3.859 2.777 5.75 4.164.934.684 1.563 1.75 2.773 2.18v-.195c-.637-.812-.801-1.93-1.387-2.777l-2.578-2.578c-2.52-3.344-5.719-6.281-9.117-8.719-2.711-1.949-8.781-4.578-9.91-7.73l-.199-.199c1.922-.219 4.172-.914 5.949-1.391 2.98-.797 5.645-.59 8.719-1.387l4.164-1.187v-.793c-1.555-1.594-2.664-3.707-4.359-5.152-4.441-3.781-9.285-7.555-14.273-10.703-2.766-1.746-6.184-2.883-9.117-4.363-.988-.496-2.719-.758-3.371-1.586-1.539-1.961-2.379-4.449-3.566-6.738-2.488-4.793-4.93-10.023-7.137-15.066-1.504-3.437-2.484-6.828-4.359-9.91-9-14.797-18.687-23.73-33.695-32.508-3.195-1.867-7.039-2.605-11.102-3.57l-6.543-.395c-1.332-.555-2.715-2.184-3.965-2.977C16.977 3.52 4.223-3.312.539 5.672-1.785 11.34 4.016 16.871 6.09 19.746c1.457 2.012 3.32 4.273 4.359 6.539.688 1.492.805 2.984 1.391 4.559 1.438 3.883 2.695 8.109 4.559 11.695.941 1.816 1.98 3.727 3.172 5.352.727.996 1.98 1.438 2.18 2.973-1.227 1.715-1.297 4.375-1.984 6.543-3.098 9.77-1.926 21.91 2.578 29.137 1.383 2.223 4.641 6.98 9.117 5.156 3.918-1.598 3.043-6.539 4.164-10.902.254-.988.098-1.715.594-2.379v.199l3.57 7.133c2.641 4.254 7.324 8.699 11.297 11.699 2.059 1.555 3.68 4.242 6.344 5.152v-.199h-.199c-.516-.805-1.324-1.137-1.98-1.781-1.551-1.523-3.277-3.414-4.559-5.156-3.613-4.902-6.805-10.27-9.711-15.855-1.391-2.668-2.598-5.609-3.77-8.324-.453-1.047-.445-2.633-1.387-3.172-1.281 1.988-3.172 3.598-4.164 5.945-1.582 3.754-1.789 8.336-2.375 13.082-.348.125-.195.039-.398.199-2.762-.668-3.73-3.508-4.758-5.949-2.594-6.164-3.078-16.09-.793-23.191.59-1.836 3.262-7.617 2.18-9.316-.516-1.691-2.219-2.672-3.172-3.965-1.18-1.598-2.355-3.703-3.172-5.551-2.125-4.805-3.113-10.203-5.352-15.062-1.07-2.324-2.875-4.676-4.359-6.738-1.645-2.289-3.484-3.977-4.758-6.742-.453-.984-1.066-2.559-.398-3.566.215-.684.516-.969 1.191-1.191 1.148-.887 4.352.297 5.547.793 3.18 1.32 5.832 2.578 8.527 4.363 1.289.855 2.598 2.512 4.16 2.973h1.785c2.789.641 5.914.195 8.523.988 4.609 1.402 8.738 3.582 12.488 5.949 11.422 7.215 20.766 17.48 27.156 29.734 1.027 1.973 1.473 3.852 2.379 5.945 1.824 4.219 4.125 8.559 5.941 12.688 1.816 4.113 3.582 8.27 6.148 11.695 1.348 1.801 6.551 2.766 8.918 3.766 1.66.699 4.379 1.43 5.949 2.379 3 1.809 5.906 3.965 8.723 5.945 1.402.992 5.73 3.168 5.945 4.957zm-88.605-75.52c-1.453-.027-2.48.156-3.566.395v.199h.195c.695 1.422 1.918 2.34 2.777 3.566l1.98 4.164.199-.195c1.227-.867 1.789-2.25 1.781-4.363-.492-.52-.562-1.164-.992-1.785-.562-.824-1.66-1.289-2.375-1.98zm0 0"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Databases', 'SQLite', 'sqlite', '<svg width="22" height="22" viewBox="0 0 128 128" xmlns="http://www.w3.org/2000/svg"><defs><linearGradient id="sqlite-original-a" x1="-15.615" x2="-6.741" y1="-9.108" y2="-9.108" gradientTransform="rotate(90 -90.486 64.634) scale(9.2712)" gradientUnits="userSpaceOnUse"><stop stop-color="#95d7f4" offset="0"/><stop stop-color="#0f7fcc" offset=".92"/><stop stop-color="#0f7fcc" offset="1"/></linearGradient></defs><path d="M69.5 99.176c-.059-.73-.094-1.2-.094-1.2S67.2 83.087 64.57 78.642c-.414-.707.043-3.594 1.207-7.88.68 1.169 3.54 6.192 4.118 7.81.648 1.824.78 2.347.78 2.347s-1.57-8.082-4.144-12.797a162.286 162.286 0 012.004-6.265c.973 1.71 3.313 5.859 3.828 7.3.102.293.192.543.27.774.023-.137.05-.274.074-.414-.59-2.504-1.75-6.86-3.336-10.082 3.52-18.328 15.531-42.824 27.84-53.754H16.9c-5.387 0-9.789 4.406-9.789 9.789v88.57c0 5.383 4.406 9.789 9.79 9.789h52.897a118.657 118.657 0 01-.297-14.652" fill="#0b7fcc"/><path d="M65.777 70.762c.68 1.168 3.54 6.188 4.117 7.809.649 1.824.781 2.347.781 2.347s-1.57-8.082-4.144-12.797a164.535 164.535 0 012.004-6.27c.887 1.567 2.922 5.169 3.652 6.872l.082-.961c-.648-2.496-1.633-5.766-2.898-8.328 3.242-16.871 13.68-38.97 24.926-50.898H16.899a6.94 6.94 0 00-6.934 6.933v82.11c17.527-6.731 38.664-12.88 56.855-12.614-.672-2.605-1.441-4.96-2.25-6.324-.414-.707.043-3.597 1.207-7.879" fill="url(#sqlite-original-a)"/><path d="M115.95 2.781c-5.5-4.906-12.164-2.933-18.734 2.899a44.347 44.347 0 00-2.914 2.859c-11.25 11.926-21.684 34.023-24.926 50.895 1.262 2.563 2.25 5.832 2.894 8.328.168.64.32 1.242.442 1.754.285 1.207.437 1.996.437 1.996s-.101-.383-.515-1.582c-.078-.23-.168-.484-.27-.773-.043-.125-.105-.274-.172-.434-.734-1.703-2.765-5.305-3.656-6.867-.762 2.25-1.437 4.36-2.004 6.265 2.578 4.715 4.149 12.797 4.149 12.797s-.137-.523-.782-2.347c-.578-1.621-3.441-6.64-4.117-7.809-1.164 4.281-1.625 7.172-1.207 7.88.809 1.362 1.574 3.722 2.25 6.323 1.524 5.867 2.586 13.012 2.586 13.012s.031.469.094 1.2a118.653 118.653 0 00.297 14.651c.504 6.11 1.453 11.363 2.664 14.172l.828-.449c-1.781-5.535-2.504-12.793-2.188-21.156.48-12.793 3.422-28.215 8.856-44.289 9.191-24.27 21.938-43.738 33.602-53.035-10.633 9.602-25.023 40.684-29.332 52.195-4.82 12.891-8.238 24.984-10.301 36.574 3.55-10.863 15.047-15.53 15.047-15.53s5.637-6.958 12.227-16.888c-3.95.903-10.43 2.442-12.598 3.352-3.2 1.344-4.067 1.8-4.067 1.8s10.371-6.312 19.27-9.171c12.234-19.27 25.562-46.648 12.141-58.621" fill="#003956"/></svg>', 2);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Databases', 'PostgreSQL', 'postgresql', '<svg width="22" height="22" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 128 128"><path d="M93.809 92.112c.785-6.533.55-7.492 5.416-6.433l1.235.108c3.742.17 8.637-.602 11.513-1.938 6.191-2.873 9.861-7.668 3.758-6.409-13.924 2.873-14.881-1.842-14.881-1.842 14.703-21.815 20.849-49.508 15.543-56.287-14.47-18.489-39.517-9.746-39.936-9.52l-.134.025c-2.751-.571-5.83-.912-9.289-.968-6.301-.104-11.082 1.652-14.709 4.402 0 0-44.683-18.409-42.604 23.151.442 8.841 12.672 66.898 27.26 49.362 5.332-6.412 10.484-11.834 10.484-11.834 2.558 1.699 5.622 2.567 8.834 2.255l.249-.212c-.078.796-.044 1.575.099 2.497-3.757 4.199-2.653 4.936-10.166 6.482-7.602 1.566-3.136 4.355-.221 5.084 3.535.884 11.712 2.136 17.238-5.598l-.22.882c1.474 1.18 1.375 8.477 1.583 13.69.209 5.214.558 10.079 1.621 12.948 1.063 2.868 2.317 10.256 12.191 8.14 8.252-1.764 14.561-4.309 15.136-27.985"/><path d="M75.458 125.256c-4.367 0-7.211-1.689-8.938-3.32-2.607-2.46-3.641-5.629-4.259-7.522l-.267-.79c-1.244-3.358-1.666-8.193-1.916-14.419-.038-.935-.064-1.898-.093-2.919-.021-.747-.047-1.684-.085-2.664a18.8 18.8 0 01-4.962 1.568c-3.079.526-6.389.356-9.84-.507-2.435-.609-4.965-1.871-6.407-3.82-4.203 3.681-8.212 3.182-10.396 2.453-3.853-1.285-7.301-4.896-10.542-11.037-2.309-4.375-4.542-10.075-6.638-16.943-3.65-11.96-5.969-24.557-6.175-28.693C4.292 23.698 7.777 14.44 15.296 9.129 27.157.751 45.128 5.678 51.68 7.915c4.402-2.653 9.581-3.944 15.433-3.851 3.143.051 6.136.327 8.916.823 2.9-.912 8.628-2.221 15.185-2.139 12.081.144 22.092 4.852 28.949 13.615 4.894 6.252 2.474 19.381.597 26.651-2.642 10.226-7.271 21.102-12.957 30.57 1.544.011 3.781-.174 6.961-.831 6.274-1.295 8.109 2.069 8.607 3.575 1.995 6.042-6.677 10.608-9.382 11.864-3.466 1.609-9.117 2.589-13.745 2.377l-.202-.013-1.216-.107-.12 1.014-.116.991c-.311 11.999-2.025 19.598-5.552 24.619-3.697 5.264-8.835 6.739-13.361 7.709-1.544.33-2.947.474-4.219.474zm-9.19-43.671c2.819 2.256 3.066 6.501 3.287 14.434.028.99.054 1.927.089 2.802.106 2.65.355 8.855 1.327 11.477.137.371.26.747.39 1.146 1.083 3.316 1.626 4.979 6.309 3.978 3.931-.843 5.952-1.599 7.534-3.851 2.299-3.274 3.585-9.86 3.821-19.575l4.783.116-4.75-.57.14-1.186c.455-3.91.783-6.734 3.396-8.602 2.097-1.498 4.486-1.353 6.389-1.01-2.091-1.58-2.669-3.433-2.823-4.193l-.399-1.965 1.121-1.663c6.457-9.58 11.781-21.354 14.609-32.304 2.906-11.251 2.02-17.226 1.134-18.356-11.729-14.987-32.068-8.799-34.192-8.097l-.359.194-1.8.335-.922-.191c-2.542-.528-5.366-.82-8.393-.869-4.756-.08-8.593 1.044-11.739 3.431l-2.183 1.655-2.533-1.043c-5.412-2.213-21.308-6.662-29.696-.721-4.656 3.298-6.777 9.76-6.305 19.207.156 3.119 2.275 14.926 5.771 26.377 4.831 15.825 9.221 21.082 11.054 21.693.32.108 1.15-.537 1.976-1.529a270.708 270.708 0 0110.694-12.07l2.77-2.915 3.349 2.225c1.35.897 2.839 1.406 4.368 1.502l7.987-6.812-1.157 11.808c-.026.265-.039.626.065 1.296l.348 2.238-1.51 1.688-.174.196 4.388 2.025 1.836-2.301z"/><path fill="#336791" d="M115.731 77.44c-13.925 2.873-14.882-1.842-14.882-1.842 14.703-21.816 20.849-49.51 15.545-56.287C101.924.823 76.875 9.566 76.457 9.793l-.135.024c-2.751-.571-5.83-.911-9.291-.967-6.301-.103-11.08 1.652-14.707 4.402 0 0-44.684-18.408-42.606 23.151.442 8.842 12.672 66.899 27.26 49.363 5.332-6.412 10.483-11.834 10.483-11.834 2.559 1.699 5.622 2.567 8.833 2.255l.25-.212c-.078.796-.042 1.575.1 2.497-3.758 4.199-2.654 4.936-10.167 6.482-7.602 1.566-3.136 4.355-.22 5.084 3.534.884 11.712 2.136 17.237-5.598l-.221.882c1.473 1.18 2.507 7.672 2.334 13.557-.174 5.885-.29 9.926.871 13.082 1.16 3.156 2.316 10.256 12.192 8.14 8.252-1.768 12.528-6.351 13.124-13.995.422-5.435 1.377-4.631 1.438-9.49l.767-2.3c.884-7.367.14-9.743 5.225-8.638l1.235.108c3.742.17 8.639-.602 11.514-1.938 6.19-2.871 9.861-7.667 3.758-6.408z"/><path fill="#fff" d="M75.957 122.307c-8.232 0-10.84-6.519-11.907-9.185-1.562-3.907-1.899-19.069-1.551-31.503a1.59 1.59 0 011.64-1.55 1.594 1.594 0 011.55 1.639c-.401 14.341.168 27.337 1.324 30.229 1.804 4.509 4.54 8.453 12.275 6.796 7.343-1.575 10.093-4.359 11.318-11.46.94-5.449 2.799-20.951 3.028-24.01a1.593 1.593 0 011.71-1.472 1.597 1.597 0 011.472 1.71c-.239 3.185-2.089 18.657-3.065 24.315-1.446 8.387-5.185 12.191-13.794 14.037-1.463.313-2.792.453-4 .454zM31.321 90.466a6.71 6.71 0 01-2.116-.35c-5.347-1.784-10.44-10.492-15.138-25.885-3.576-11.717-5.842-23.947-6.041-27.922-.589-11.784 2.445-20.121 9.02-24.778 13.007-9.216 34.888-.44 35.813-.062a1.596 1.596 0 01-1.207 2.955c-.211-.086-21.193-8.492-32.768-.285-5.622 3.986-8.203 11.392-7.672 22.011.167 3.349 2.284 15.285 5.906 27.149 4.194 13.742 8.967 22.413 13.096 23.79.648.216 2.62.873 5.439-2.517A245.272 245.272 0 0145.88 73.046a1.596 1.596 0 012.304 2.208c-.048.05-4.847 5.067-10.077 11.359-2.477 2.979-4.851 3.853-6.786 3.853zm69.429-13.445a1.596 1.596 0 01-1.322-2.487c14.863-22.055 20.08-48.704 15.612-54.414-5.624-7.186-13.565-10.939-23.604-11.156-7.433-.16-13.341 1.738-14.307 2.069l-.243.099c-.971.305-1.716-.227-1.997-.849a1.6 1.6 0 01.631-2.025c.046-.027.192-.089.429-.176l-.021.006.021-.007c1.641-.601 7.639-2.4 15.068-2.315 11.108.118 20.284 4.401 26.534 12.388 2.957 3.779 2.964 12.485.019 23.887-3.002 11.625-8.651 24.118-15.497 34.277-.306.457-.81.703-1.323.703zm.76 10.21c-2.538 0-4.813-.358-6.175-1.174-1.4-.839-1.667-1.979-1.702-2.584-.382-6.71 3.32-7.878 5.208-8.411-.263-.398-.637-.866-1.024-1.349-1.101-1.376-2.609-3.26-3.771-6.078-.182-.44-.752-1.463-1.412-2.648-3.579-6.418-11.026-19.773-6.242-26.612 2.214-3.165 6.623-4.411 13.119-3.716C97.6 28.837 88.5 10.625 66.907 10.271c-6.494-.108-11.82 1.889-15.822 5.93-8.96 9.049-8.636 25.422-8.631 25.586a1.595 1.595 0 11-3.19.084c-.02-.727-.354-17.909 9.554-27.916C53.455 9.272 59.559 6.96 66.96 7.081c13.814.227 22.706 7.25 27.732 13.101 5.479 6.377 8.165 13.411 8.386 15.759.165 1.746-1.088 2.095-1.341 2.147l-.576.013c-6.375-1.021-10.465-.312-12.156 2.104-3.639 5.201 3.406 17.834 6.414 23.229.768 1.376 1.322 2.371 1.576 2.985.988 2.396 2.277 4.006 3.312 5.3.911 1.138 1.7 2.125 1.982 3.283.131.23 1.99 2.98 13.021.703 2.765-.57 4.423-.083 4.93 1.45.997 3.015-4.597 6.532-7.694 7.97-2.775 1.29-7.204 2.106-11.036 2.106zm-4.696-4.021c.35.353 2.101.962 5.727.806 3.224-.138 6.624-.839 8.664-1.786 2.609-1.212 4.351-2.567 5.253-3.492l-.5.092c-7.053 1.456-12.042 1.262-14.828-.577a6.162 6.162 0 01-.54-.401c-.302.119-.581.197-.78.253-1.58.443-3.214.902-2.996 5.105zm-45.562 8.915c-1.752 0-3.596-.239-5.479-.71-1.951-.488-5.24-1.957-5.19-4.37.057-2.707 3.994-3.519 5.476-3.824 5.354-1.103 5.703-1.545 7.376-3.67.488-.619 1.095-1.39 1.923-2.314 1.229-1.376 2.572-2.073 3.992-2.073.989 0 1.8.335 2.336.558 1.708.708 3.133 2.42 3.719 4.467.529 1.847.276 3.625-.71 5.006-3.237 4.533-7.886 6.93-13.443 6.93zm-7.222-4.943c.481.372 1.445.869 2.518 1.137 1.631.408 3.213.615 4.705.615 4.546 0 8.196-1.882 10.847-5.594.553-.774.387-1.757.239-2.274-.31-1.083-1.08-2.068-1.873-2.397-.43-.178-.787-.314-1.115-.314-.176 0-.712 0-1.614 1.009a41.146 41.146 0 00-1.794 2.162c-2.084 2.646-3.039 3.544-9.239 4.821-1.513.31-2.289.626-2.674.835zm12.269-7.36a1.596 1.596 0 01-1.575-1.354 8.218 8.218 0 01-.08-.799c-4.064-.076-7.985-1.82-10.962-4.926-3.764-3.927-5.477-9.368-4.699-14.927.845-6.037.529-11.366.359-14.229-.047-.796-.081-1.371-.079-1.769.003-.505.013-1.844 4.489-4.113 1.592-.807 4.784-2.215 8.271-2.576 5.777-.597 9.585 1.976 10.725 7.246 3.077 14.228.244 20.521-1.825 25.117-.385.856-.749 1.664-1.04 2.447l-.257.69c-1.093 2.931-2.038 5.463-1.748 7.354a1.595 1.595 0 01-1.335 1.819l-.244.02zM42.464 42.26l.062 1.139c.176 2.974.504 8.508-.384 14.86-.641 4.585.759 9.06 3.843 12.276 2.437 2.542 5.644 3.945 8.94 3.945h.068c.369-1.555.982-3.197 1.642-4.966l.255-.686c.329-.884.714-1.74 1.122-2.646 1.991-4.424 4.47-9.931 1.615-23.132-.565-2.615-1.936-4.128-4.189-4.627-4.628-1.022-11.525 2.459-12.974 3.837zm9.63-.677c-.08.564 1.033 2.07 2.485 2.271 1.449.203 2.689-.975 2.768-1.539.079-.564-1.033-1.186-2.485-1.388-1.451-.202-2.691.092-2.768.656zm2.818 2.826l-.407-.028c-.9-.125-1.81-.692-2.433-1.518-.219-.29-.576-.852-.505-1.354.101-.736.999-1.177 2.4-1.177.313 0 .639.023.967.069.766.106 1.477.327 2.002.62.91.508.977 1.075.936 1.368-.112.813-1.405 2.02-2.96 2.02zm-2.289-2.732c.045.348.907 1.496 2.029 1.651l.261.018c1.036 0 1.81-.815 1.901-1.082-.096-.182-.762-.634-2.025-.81a5.823 5.823 0 00-.821-.059c-.812 0-1.243.183-1.345.282zm43.605-1.245c.079.564-1.033 2.07-2.484 2.272-1.45.202-2.691-.975-2.771-1.539-.076-.564 1.036-1.187 2.486-1.388 1.45-.203 2.689.092 2.769.655zm-2.819 2.56c-1.396 0-2.601-1.086-2.7-1.791-.115-.846 1.278-1.489 2.712-1.688.316-.044.629-.066.93-.066 1.238 0 2.058.363 2.14.949.053.379-.238.964-.739 1.492-.331.347-1.026.948-1.973 1.079l-.37.025zm.943-3.013c-.276 0-.564.021-.856.061-1.441.201-2.301.779-2.259 1.089.048.341.968 1.332 2.173 1.332l.297-.021c.787-.109 1.378-.623 1.66-.919.443-.465.619-.903.598-1.052-.028-.198-.56-.49-1.613-.49zm3.965 32.843a1.594 1.594 0 01-1.324-2.483c3.398-5.075 2.776-10.25 2.175-15.255-.257-2.132-.521-4.337-.453-6.453.07-2.177.347-3.973.614-5.71.317-2.058.617-4.002.493-6.31a1.595 1.595 0 113.186-.172c.142 2.638-.197 4.838-.525 6.967-.253 1.643-.515 3.342-.578 5.327-.061 1.874.178 3.864.431 5.97.64 5.322 1.365 11.354-2.691 17.411a1.596 1.596 0 01-1.328.708z"/></svg>', 3);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Tools', '85%', 6)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Tools';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Tools', 'Microsoft Excel', 'excel', '<svg class="skill-brand-svg excel-pill-svg" data-brand="excel" viewBox="0 17.9 512 476.2" width="22" height="22"><defs><linearGradient id="excel-tile-grad-pill" x1="45.5" x2="216.4" y1="108" y2="404" gradientUnits="userSpaceOnUse"><stop offset="0%" stop-color="#18884F"/><stop offset="0.5" stop-color="#117E43"/><stop offset="1" stop-color="#0B6631"/></linearGradient></defs><path d="m321.5 244.1-202.4-35.7v263.9c0 12.1 9.8 21.8 21.8 21.8h349.3c12.1 0 21.8-9.8 21.8-21.8v-97.2z" fill="#0D5329"/><path d="M321.5 17.9H140.9c-12.1 0-21.8 9.8-21.8 21.8v97.2L321.5 256l107.2 35.7L512 256V136.9z" fill="#187B44"/><path d="M119.1 136.9h202.4V256H119.1z" fill="#107C41"/><path d="M490.2 17.9H321.5V137H512V39.7c0-12.1-9.8-21.8-21.8-21.8" fill="#1E8E4F"/><path d="M321.5 256H512v119.1H321.5z" fill="#107C41"/><path d="M21.8 125h218.3c12.1 0 21.8 9.8 21.8 21.8v218.3c0 12.1-9.8 21.8-21.8 21.8H21.8C9.8 387 0 377.2 0 365.2V146.8c0-12 9.8-21.8 21.8-21.8" fill="url(#excel-tile-grad-pill)"/><path class="keep-white" data-keep-white="true" d="m67.6 326.9 45.9-71.1L71.4 185h33.8l23 45.2c2.1 4.3 3.6 7.5 4.4 9.6h.3c1.5-3.4 3.1-6.8 4.8-10l24.5-44.8h31.1l-43.1 70.3 44.2 71.5h-33.1l-26.5-49.7c-1.2-2.1-2.3-4.3-3.2-6.6h-.4c-.8 2.3-1.8 4.4-3.1 6.4l-27.3 49.9z" fill="#FFFFFF"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Tools', 'Jupyter Notebook', 'jupyter', '<svg class="skill-brand-svg jupyter-pill-svg" data-brand="jupyter" viewBox="0 0 128 128" width="22" height="22"><path class="jupyter-dot" data-jupyter-dot="true" d="M109.766 7.281a7.691 7.691 0 01-1.09 4.282 7.583 7.583 0 01-3.262 2.949 7.49 7.49 0 01-4.34.62 7.525 7.525 0 01-3.953-1.913A7.642 7.642 0 0195.137 5a7.606 7.606 0 012.629-3.531 7.509 7.509 0 014.136-1.461 7.51 7.51 0 015.422 1.996 7.627 7.627 0 012.438 5.273zm0 0" fill="#767677"/><path d="M65.758 96.79c-20.098 0-37.649-7.364-46.766-18.267a49.95 49.95 0 0018.102 24.254 49.251 49.251 0 0028.676 9.215 49.279 49.279 0 0028.675-9.215 49.917 49.917 0 0018.094-24.254C103.406 89.426 85.855 96.79 65.758 96.79zm0 0M65.75 25.883c20.098 0 37.652 7.367 46.766 18.265a49.95 49.95 0 00-18.102-24.253 49.27 49.27 0 00-28.672-9.22 49.27 49.27 0 00-28.672 9.22A49.909 49.909 0 0018.97 44.148C28.102 33.27 45.652 25.883 65.75 25.883zm0 0" fill="#F37626"/><path class="jupyter-dot" data-jupyter-dot="true" d="M38.164 117.984a9.671 9.671 0 01-1.371 5.399 9.5 9.5 0 01-9.59 4.504 9.405 9.405 0 01-4.98-2.418 9.671 9.671 0 01-2.809-4.797 9.73 9.73 0 01.313-5.567 9.624 9.624 0 013.328-4.453 9.466 9.466 0 0112.043.688 9.63 9.63 0 013.066 6.648zm0 0" fill="#989798"/><path class="jupyter-dot" data-jupyter-dot="true" d="M21.285 23.418a5.53 5.53 0 01-3.14-.816 5.627 5.627 0 01-2.618-5.672 5.612 5.612 0 011.407-2.95 5.593 5.593 0 012.789-1.664 5.46 5.46 0 013.238.184 5.539 5.539 0 012.586 1.969 5.66 5.66 0 01-.399 7.129 5.557 5.557 0 01-3.867 1.82zm0 0" fill="#6f7070"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Tools', 'Anaconda', 'anaconda', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#44A833"><circle cx="12" cy="12" r="10" stroke="#44A833" stroke-width="2" fill="none"/><path d="M7 12c0-2.8 2.2-5 5-5s5 2.2 5 5-2.2 5-5 5-5-2.2-5-5z" fill="#44A833"/></svg>', 2);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Tools', 'VS Code', 'vscode', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#007ACC"><path d="M17.5 2l-7.7 7.2L5 6 2 7.7v8.6L5 18l4.8-3.2 7.7 7.2L22 20.4V3.6L17.5 2zm-.5 14.5l-5.6-4.5 5.6-4.5v9z"/></svg>', 3);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Version Control', '85%', 7)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Version Control';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Version Control', 'Git', 'git', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#F05032"><path d="M21.6 10.9L13.1 2.4a1.7 1.7 0 0 0-2.4 0L8.4 4.7l3 3a1.8 1.8 0 0 1 2.3 2.3l2.9 2.9a1.8 1.8 0 1 1-1.2 1.2l-2.8-2.8v4.5a1.8 1.8 0 1 1-1.7 0v-4.6a1.8 1.8 0 0 1-.9-2.4l-3-3L2.4 10.9a1.7 1.7 0 0 0 0 2.4l8.5 8.5a1.7 1.7 0 0 0 2.4 0l8.3-8.3a1.7 1.7 0 0 0 0-2.6z"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Version Control', 'GitHub', 'github', '<svg class="skill-brand-svg github-pill-svg" data-brand="github" viewBox="0 0 24 24" width="22" height="22" fill="currentColor"><path fill="currentColor" d="M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.3 0 .315.225.69.825.57A12.02 12.02 0 0 0 24 12c0-6.63-5.37-12-12-12z"/></svg>', 1);
INSERT INTO skill_categories (name, badge, sort_order)
VALUES ('Deployment & Web Frameworks', '82%', 8)
ON CONFLICT (name) DO UPDATE SET badge = EXCLUDED.badge, sort_order = EXCLUDED.sort_order;

DELETE FROM skill_items WHERE category_name = 'Deployment & Web Frameworks';
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deployment & Web Frameworks', 'Flask', 'flask', '<svg viewBox="0 0 24 24" width="22" height="22" fill="none"><path d="M10 2v5.5l-5.8 11.6A2 2 0 0 0 6 22h12a2 2 0 0 0 1.8-2.9L14 7.5V2h-4z" fill="#0F172A" stroke="#00F2FE" stroke-width="1.8" stroke-linejoin="round"/><path d="M8.5 2h7M7 16h10" stroke="#00F2FE" stroke-width="1.8" stroke-linecap="round"/><circle cx="10" cy="18" r="1" fill="#00F2FE"/><circle cx="14" cy="17" r="1.5" fill="#38BDF8"/></svg>', 0);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deployment & Web Frameworks', 'FastAPI', 'fastapi', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#009688"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 14.5l-4-5.5h3V6l4 5.5h-3v5z"/></svg>', 1);
INSERT INTO skill_items (category_name, name, key, svg, sort_order) VALUES ('Deployment & Web Frameworks', 'Streamlit', 'streamlit', '<svg viewBox="0 0 24 24" width="22" height="22" fill="#FF4B4B"><path d="M16.673 11.32l6.862-3.618c.233-.136.554.12.442.387L20.463 17.1zm-8.556-.229l3.473-5.187c.203-.328.578-.316.793-.028l7.886 11.75zm-3.375 7.25c-.28 0-.835-.284-.993-.716l-3.72-9.46c-.118-.331.139-.614.48-.464l19.474 10.306c-.149.147-.453.337-.72.334z"/></svg>', 2);

-- D. Education Milestones
INSERT INTO education (id, degree, institution, timeline, status, grade, color, details, link, sort_order)
VALUES ('edu_btech_cse', 'B.Tech in Computer Science & Engineering', 'KMBB College of Engineering and Technology', '2023 - 2027', 'In Progress', 'In Progress', 'cyan', 'Affiliated with Biju Patnaik University of Technology (BPUT), Rourkela, Odisha. Deep focus on Algorithms, Data Structures, Database Systems, Artificial Intelligence, and Applied Machine Learning.', '', 0)
ON CONFLICT (id) DO UPDATE SET
    degree = EXCLUDED.degree,
    institution = EXCLUDED.institution,
    timeline = EXCLUDED.timeline,
    status = EXCLUDED.status,
    grade = EXCLUDED.grade,
    color = EXCLUDED.color,
    details = EXCLUDED.details,
    link = EXCLUDED.link,
    sort_order = EXCLUDED.sort_order;

INSERT INTO education (id, degree, institution, timeline, status, grade, color, details, link, sort_order)
VALUES ('edu_higher_secondary', 'Higher Secondary (+2 Science)', 'Dr. Harekrushna Mahatab College, Kupari', '2021 - 2023', 'Completed', 'First Division: 65%', 'blue', 'Council of Higher Secondary Education (CHSE), Odisha. Specialization in Physics, Chemistry, Mathematics, and Statistics.', '', 1)
ON CONFLICT (id) DO UPDATE SET
    degree = EXCLUDED.degree,
    institution = EXCLUDED.institution,
    timeline = EXCLUDED.timeline,
    status = EXCLUDED.status,
    grade = EXCLUDED.grade,
    color = EXCLUDED.color,
    details = EXCLUDED.details,
    link = EXCLUDED.link,
    sort_order = EXCLUDED.sort_order;

INSERT INTO education (id, degree, institution, timeline, status, grade, color, details, link, sort_order)
VALUES ('edu_matriculation', 'Matriculation (10th Secondary School)', 'Shakuntala High School, Jirital', '2020 - 2021', 'Completed', 'Aggregate: 78%', 'purple', 'Completed secondary schooling under Board of Secondary Education (BSE), Odisha with strong foundations in Mathematics and Science.', '', 2)
ON CONFLICT (id) DO UPDATE SET
    degree = EXCLUDED.degree,
    institution = EXCLUDED.institution,
    timeline = EXCLUDED.timeline,
    status = EXCLUDED.status,
    grade = EXCLUDED.grade,
    color = EXCLUDED.color,
    details = EXCLUDED.details,
    link = EXCLUDED.link,
    sort_order = EXCLUDED.sort_order;


-- E. Resumes & Settings
-- -------------------------------------------------------------------------
-- SEED EXPERIENCES DATA
-- -------------------------------------------------------------------------
INSERT INTO experiences (id, role, company, duration, icon, color, bullets, sort_order)
VALUES
('exp_ds_intern', 'Data Science Intern', 'Tech Solutions Inc. (Remote)', 'Dec 2024 - Mar 2025', 'briefcase', 'cyan', '["Assisted in building custom ETL pipelines parsing JSON web-traffic datasets.", "Reduced processing anomalies by 18% implementing rigorous Pandas validation.", "Automated reports dashboarding KPIs weekly for project stakeholder viewings."]'::jsonb, 1),
('exp_freelance_analyst', 'Freelance Analyst', 'Upwork / Fiverr Client Contracts', '2023 - Present', 'chart', 'blue', '["Transformed unstructured Excel sheets into premium interactive dashboards in Power BI.", "Designed SQL triggers and custom indices tuning performance on high-load stores.", "Provided cohort metrics analysis for global local-brand retail storefronts."]'::jsonb, 2),
('exp_personal_ai', 'Personal Projects & AI Engineering', 'Self-Initiated Deployments', 'Continuous Development', 'rocket', 'purple', '["Programmed statistical modules calculating confidence metrics on custom genomic tests.", "Maintained Git repositories hosting scripts that parse real-time financial market parameters.", "Deployed web interfaces processing regression computations dynamically in-browser."]'::jsonb, 3)
ON CONFLICT (id) DO UPDATE SET
    role = EXCLUDED.role,
    company = EXCLUDED.company,
    duration = EXCLUDED.duration,
    icon = EXCLUDED.icon,
    color = EXCLUDED.color,
    bullets = EXCLUDED.bullets,
    sort_order = EXCLUDED.sort_order,
    updated_at = CURRENT_TIMESTAMP;

INSERT INTO resumes (id, title, file_name, file_path, file_size, uploaded_at, is_active, drive_url)
VALUES ('resume_ats_live', 'Subhankar Giri — Data Scientist & AI/ML Resume', 'Subhankar_Giri_ATS_Resume_No_Photo.pdf', 'assets/uploads/resume/Subhankar_Giri_ATS_Resume_No_Photo.pdf', '127.5 KB', '15 Nov 2026', TRUE, 'https://drive.google.com/file/d/1vtCEfBZiPKz9CQ8ARMHXGsyeW9zrHi7P/view?usp=drive_link')
ON CONFLICT (id) DO UPDATE SET
    title = EXCLUDED.title,
    file_name = EXCLUDED.file_name,
    file_path = EXCLUDED.file_path,
    file_size = EXCLUDED.file_size,
    uploaded_at = EXCLUDED.uploaded_at,
    is_active = EXCLUDED.is_active,
    drive_url = EXCLUDED.drive_url;

INSERT INTO site_settings (key, value, updated_at)
VALUES ('moreCertificatesDriveUrl', 'https://drive.google.com/drive/folders/1rhWWTwEuRvtgEDp8v48kL5W7qvmzBDaY?usp=drive_link', CURRENT_TIMESTAMP)
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = CURRENT_TIMESTAMP;

INSERT INTO site_settings (key, value, updated_at)
VALUES ('certificatesDriveFolder', 'https://drive.google.com/drive/folders/1rhWWTwEuRvtgEDp8v48kL5W7qvmzBDaY?usp=drive_link', CURRENT_TIMESTAMP)
ON CONFLICT (key) DO UPDATE SET value = EXCLUDED.value, updated_at = CURRENT_TIMESTAMP;


-- F. Compiled High-Performance Cache (portfolio_state)
INSERT INTO portfolio_state (id, data, updated_at)
VALUES ('main', '{"projects": [{"id": "thiranex", "title": "Thiranex Data Science Unified Portal", "categoryBadge": "DATA SCIENCE", "categoryTag": "data-science ai ml python", "description": "An interactive 4-in-1 full-stack Data Science web application covering automated data cleaning, predictive ML modeling, statistical workforce EDA, and an enterprise customer churn AI simulator with financial ROI optimization.", "codeUrl": "https://github.com/thesubhankar", "demoUrl": "https://thiranex-internship-njtpmctjcmcphu6hywitxa.streamlit.app/", "slides": [{"webp": "assets/uploads/projects/thrianex image/thumblain.webp", "alt": "Thiranex Data Science Unified Portal Overview"}, {"webp": "assets/uploads/projects/thrianex image/task1_data_cleaning.webp", "alt": "Automated Data Cleaning & Imputation Pipeline"}, {"webp": "assets/uploads/projects/thrianex image/task2_store_sales_ml.webp", "alt": "Store Sales Predictive Forecasting Engine"}, {"webp": "assets/uploads/projects/thrianex image/task3_workforce_eda.webp", "alt": "Statistical Workforce Analytics & EDA Module"}, {"webp": "assets/uploads/projects/thrianex image/task4_retail_churn_ai.webp", "alt": "Enterprise Customer Churn AI Simulator"}], "skills": ["Python", "Streamlit", "Pandas", "NumPy", "Scikit-learn", "Matplotlib", "Seaborn", "GitHub"]}, {"id": "student", "title": "Student Management System", "categoryBadge": "PYTHON / APPLICATION", "categoryTag": "python ai", "description": "A comprehensive desktop & web application for educational institutions featuring student records management, fee tracking, academic analytics, and automated reporting.", "codeUrl": "https://github.com/thesubhankar", "demoUrl": "https://share.streamlit.io/user/thesubhankar", "slides": [{"webp": "assets/uploads/projects/employee/emp_slide1.webp", "alt": "Student Management System Overview & Student Directory"}, {"webp": "assets/uploads/projects/employee/emp_slide2.webp", "alt": "Student Enrollment Analytics & SQLite Relational Backend"}, {"webp": "assets/uploads/projects/employee/emp_slide3.webp", "alt": "Student Digital ID Card Generation & Tkinter GUI"}], "skills": ["Python", "Tkinter", "SQLite", "ReportLab", "Pandas"]}, {"id": "movie", "title": "Movie Recommendation System", "categoryBadge": "AI & MACHINE LEARNING", "categoryTag": "ai ml python", "description": "An end-to-end Machine Learning recommendation engine utilizing Content-Based filtering with Cosine Similarity and CountVectorizer on a 5000+ TMDB movie database.", "codeUrl": "https://github.com/thesubhankar", "demoUrl": "https://share.streamlit.io/user/thesubhankar", "slides": [{"webp": "assets/uploads/projects/movie/movie_slide1.webp", "alt": "TMDB Movie Recommendation UI & Search"}, {"webp": "assets/uploads/projects/movie/movie_slide2.webp", "alt": "Cosine Similarity Vector Space Matrix & Model Pipeline"}, {"webp": "assets/uploads/projects/movie/movie_slide3.webp", "alt": "High-Accuracy Similarity Rank Recommendations with Posters"}], "skills": ["Python", "Machine Learning", "Scikit-learn", "Streamlit", "Pandas", "NLP"]}, {"id": "logistics", "title": "Logistics Operations Telematics", "categoryBadge": "DATA ANALYSIS & TELEMATICS", "categoryTag": "data-analysis bi", "description": "Interactive fleet telematics analytical reporting dashboard monitoring delivery delays, idle times, fuel efficiency anomalies, and transit bottlenecks across routes.", "codeUrl": "https://github.com/thesubhankar", "demoUrl": "https://share.streamlit.io/user/thesubhankar", "slides": [{"webp": "assets/uploads/projects/logistics/logistics_slide1.webp", "alt": "Fleet Telematics KPI Dashboard Overview"}, {"webp": "assets/uploads/projects/logistics/logistics_slide2.webp", "alt": "Route Delay Analysis & Idle Time Hotspot Heatmaps"}, {"webp": "assets/uploads/projects/logistics/logistics_slide3.webp", "alt": "Executive Logistics Cost Optimization Report"}], "skills": ["Python", "Power BI", "Pandas", "Seaborn", "SQL", "EDA"]}, {"id": "supply", "title": "Supply Chain Inventory Analytics", "categoryBadge": "DATA ANALYSIS & FORECASTING", "categoryTag": "data-analysis bi", "description": "Data analytics pipeline for supply chain inventory balancing, stockout avoidance, order frequency tracking, and multi-tier warehouse replenishment forecasting.", "codeUrl": "https://github.com/thesubhankar", "demoUrl": "https://share.streamlit.io/user/thesubhankar", "slides": [{"webp": "assets/uploads/projects/supplychain/supply_slide1.webp", "alt": "Supply Chain Inventory Turnover & Stockout Dashboard"}, {"webp": "assets/uploads/projects/supplychain/supply_slide2.webp", "alt": "Safety Stock Threshold Optimization & Lead Time Variance"}, {"webp": "assets/uploads/projects/supplychain/supply_slide3.webp", "alt": "Multi-tier Warehouse Demand Forecast Pipeline"}], "skills": ["Python", "SQL", "Tableau", "Pandas", "NumPy", "EDA"]}], "certificates": [{"id": "cert-1", "title": "Full Stack Data Science & AIML", "issuer": "PythonSoft LLP", "date": "2024", "category": "Data Science", "credentialUrl": "https://drive.google.com/file/d/1cl2VigQ5hxvn8Rvf95aB_rDKcxp-DC7W/view?usp=drive_link", "description": "Successfully completed Full Stack Data Science & AIML training, including data science, data analysis, machine learning, and AI/ML concepts. Completed end-to-end industry project.", "image": null, "iconKey": "medal", "iconColor": "cyan", "verifyUrl": "https://drive.google.com/file/d/1cl2VigQ5hxvn8Rvf95aB_rDKcxp-DC7W/view?usp=drive_link", "color": "cyan"}, {"id": "cert-2", "title": "30 Days Python Micro Course", "issuer": "SkillCourse", "date": "2023", "category": "Programming", "credentialUrl": "https://drive.google.com/file/d/1_8l84tbuG8lmW_nmikiv928YXy97ercc/view?usp=drive_link", "description": "Comprehensive 30-day intensive program mastering Python core fundamentals, object-oriented programming (OOP), data structures, scripting, algorithms, and real-world implementation.", "image": null, "iconKey": "medal", "iconColor": "blue", "verifyUrl": "https://drive.google.com/file/d/1_8l84tbuG8lmW_nmikiv928YXy97ercc/view?usp=drive_link", "color": "cyan"}, {"id": "cert-3", "title": "SQL for Data Analysis", "issuer": "Udacity", "date": "2023", "category": "Databases", "credentialUrl": "https://github.com/thesubhankar", "description": "Detailed learning of relational database structures, schema validation, window functions, CTEs, subqueries, and database performance optimization.", "image": null, "iconKey": "medal", "iconColor": "blue", "verifyUrl": "https://github.com/thesubhankar", "color": "cyan"}, {"id": "cert-4", "title": "Power BI Desktop Complete", "issuer": "Udemy", "date": "2023", "category": "Visualization", "credentialUrl": "https://github.com/thesubhankar", "description": "Proficient modeling of DAX variables, star-schemas, cleaning processes in Power Query, and formatting premium UX analytics report dashboards.", "image": null, "iconKey": "medal", "iconColor": "orange", "verifyUrl": "https://github.com/thesubhankar", "color": "cyan"}, {"id": "cert-5", "title": "Microsoft Excel: Data Analytics & Modeling", "issuer": "Microsoft / Macquarie", "date": "2023", "category": "Analytics", "credentialUrl": "https://github.com/thesubhankar", "description": "Advanced data analysis, complex business modeling with XLOOKUP &amp; INDEX/MATCH, PivotTables, Power Query transformation, and automated interactive executive reporting.", "image": null, "iconKey": "medal", "iconColor": "green", "verifyUrl": "https://github.com/thesubhankar", "color": "cyan"}, {"id": "cert-6", "title": "Deep Learning & Neural Networks", "issuer": "Coursera / DeepLearning.AI", "date": "2024", "category": "AI & ML", "credentialUrl": "https://github.com/thesubhankar", "description": "Built neural network architectures, optimization algorithms, hyperparameter tuning, PyTorch implementations, and computer vision models.", "image": null, "iconKey": "medal", "iconColor": "purple", "verifyUrl": "https://github.com/thesubhankar", "color": "cyan"}, {"id": "cert-7", "title": "Encoder-Decoder Architecture", "issuer": "SimpliLearn / Google Cloud", "date": "2024", "category": "AI & ML", "credentialUrl": "https://drive.google.com/file/d/1PQYTXUosc0CQCNKmF9qnaavIedDubfzz/view?usp=drive_link", "description": "Gained foundational knowledge of sequence-to-sequence models and their applications in Natural Language Processing (NLP) and modern deep learning.", "image": null, "iconKey": "medal", "iconColor": "cyan", "verifyUrl": "https://drive.google.com/file/d/1PQYTXUosc0CQCNKmF9qnaavIedDubfzz/view?usp=drive_link", "color": "cyan"}, {"id": "cert-8", "title": "Introduction to Generative AI", "issuer": "Coursera / Google Cloud", "date": "2024", "category": "GenAI", "credentialUrl": "https://drive.google.com/file/d/1BpAuz2XJxlBwAC32AYEE06Y6eAdSgT-x/view?usp=drive_link", "description": "Foundation in Generative AI, Large Language Models (LLMs), attention mechanisms, and applied machine learning techniques for enterprise applications.", "image": null, "iconKey": "medal", "iconColor": "orange", "verifyUrl": "https://www.coursera.org/account/accomplishments/verify/DEFVJX3WOXGL", "color": "cyan"}, {"id": "cert-9", "title": "Introduction to Large Language Models (LLMs)", "issuer": "Simplilearn / Google Cloud", "date": "2024", "category": "GenAI", "credentialUrl": "https://drive.google.com/file/d/1LoNw328xcCGA0xyt9pPcDW8ZatINjU4V/view?usp=drive_link", "description": "Foundational knowledge of Large Language Models, Generative AI capabilities, transformer architectures, and real-world AI applications.", "image": null, "iconKey": "medal", "iconColor": "cyan", "verifyUrl": "https://drive.google.com/file/d/1LoNw328xcCGA0xyt9pPcDW8ZatINjU4V/view?usp=drive_link", "color": "cyan"}], "resume": {"filePath": "assets/uploads/resume/Subhankar_Giri_ATS_Resume_No_Photo.pdf", "fileName": "Subhankar_Giri_ATS_Resume_No_Photo.pdf", "driveUrl": "https://drive.google.com/file/d/1vtCEfBZiPKz9CQ8ARMHXGsyeW9zrHi7P/view?usp=drive_link", "lastUpdated": "November 2026", "hasUploadedPdf": true}, "skills": [{"category": "Programming", "badge": "90%", "skills": [{"name": "Python", "key": "python", "svg": "<svg viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><path fill=\"#38BDF8\" d=\"M63.391 1.988c-4.222.02-8.252.379-11.8 1.007-10.45 1.846-12.346 5.71-12.346 12.837v9.411h24.693v3.137H29.977c-7.176 0-13.46 4.313-15.426 12.521-2.268 9.405-2.368 15.275 0 25.096 1.755 7.311 5.947 12.519 13.124 12.519h8.491V67.234c0-8.151 7.051-15.34 15.426-15.34h24.665c6.866 0 12.346-5.654 12.346-12.548V15.833c0-6.693-5.646-11.72-12.346-12.837-4.244-.706-8.645-1.027-12.866-1.008zM50.037 9.557c2.55 0 4.634 2.117 4.634 4.721 0 2.593-2.083 4.69-4.634 4.69-2.56 0-4.633-2.097-4.633-4.69-.001-2.604 2.073-4.721 4.633-4.721z\" transform=\"translate(0 10.26)\"/><path fill=\"#FFD43B\" d=\"M91.682 28.38v10.966c0 8.5-7.208 15.655-15.426 15.655H51.591c-6.756 0-12.346 5.783-12.346 12.549v23.515c0 6.691 5.818 10.628 12.346 12.547 7.816 2.297 15.312 2.713 24.665 0 6.216-1.801 12.346-5.423 12.346-12.547v-9.412H63.938v-3.138h37.012c7.176 0 9.852-5.005 12.348-12.519 2.578-7.735 2.467-15.174 0-25.096-1.774-7.145-5.161-12.521-12.348-12.521h-9.268zM77.809 87.927c2.561 0 4.634 2.097 4.634 4.692 0 2.602-2.074 4.719-4.634 4.719-2.55 0-4.633-2.117-4.633-4.719 0-2.595 2.083-4.692 4.633-4.692z\" transform=\"translate(0 10.26)\"/></svg>"}]}, {"category": "Data Analysis", "badge": "88%", "skills": [{"name": "Pandas", "key": "pandas", "svg": "<svg viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><rect width=\"128\" height=\"128\" rx=\"22\" fill=\"#150458\"/><rect x=\"18\" y=\"22\" width=\"18\" height=\"84\" rx=\"5\" fill=\"#FF4A83\"/><rect x=\"44\" y=\"48\" width=\"18\" height=\"58\" rx=\"5\" fill=\"#E70488\"/><rect x=\"70\" y=\"32\" width=\"18\" height=\"74\" rx=\"5\" fill=\"#FFD43B\"/><rect x=\"96\" y=\"58\" width=\"18\" height=\"48\" rx=\"5\" fill=\"#00D2B4\"/></svg>"}, {"name": "NumPy", "key": "numpy", "svg": "<svg viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><path fill=\"#4DABCF\" d=\"M64 4l52 30v60L64 124 12 94V34z\"/><path fill=\"#013243\" d=\"M64 4v60l52 30V34z\" opacity=\"0.3\"/><path fill=\"#ffffff\" d=\"M42 42h11v21l22-21h13v44H77V65L55 86H42z\"/></svg>"}, {"name": "EDA", "key": "eda", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><rect x=\"3\" y=\"12\" width=\"4\" height=\"8\" rx=\"1\" fill=\"#22D3EE\"/><rect x=\"9.5\" y=\"7\" width=\"4\" height=\"13\" rx=\"1\" fill=\"#38BDF8\"/><rect x=\"16\" y=\"3\" width=\"4\" height=\"17\" rx=\"1\" fill=\"#A855F7\"/><path d=\"M4 10 L11 5 L18 2\" stroke=\"#FACC15\" stroke-width=\"1.8\" stroke-linecap=\"round\"/></svg>"}]}, {"category": "Data Visualization", "badge": "88%", "skills": [{"name": "Matplotlib", "key": "matplotlib", "svg": "<svg viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><path fill=\"#11557C\" d=\"M64 4a60 60 0 1 0 60 60A60 60 0 0 0 64 4zm0 108a48 48 0 1 1 48-48 48 48 0 0 1-48 48z\"/><path fill=\"#2CA02C\" d=\"M64 16a48 48 0 0 0-48 48h48z\"/><path fill=\"#FF7F0E\" d=\"M64 16v48h48A48 48 0 0 0 64 16z\"/><path fill=\"#D62728\" d=\"M64 64H16a48 48 0 0 0 48 48z\"/><path fill=\"#1F77B4\" d=\"M64 64v48a48 48 0 0 0 48-48z\"/><circle cx=\"64\" cy=\"64\" r=\"14\" fill=\"#ffffff\"/></svg>"}, {"name": "Seaborn", "key": "seaborn", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><rect width=\"24\" height=\"24\" rx=\"6\" fill=\"#0A192F\"/><path d=\"M4 14c2.5-4 5-4 8 0s5.5 4 8 0\" stroke=\"#00F2FE\" stroke-width=\"2.2\" stroke-linecap=\"round\"/><path d=\"M4 10c2.5-4 5-4 8 0s5.5 4 8 0\" stroke=\"#38BDF8\" stroke-width=\"2.2\" stroke-linecap=\"round\" opacity=\"0.8\"/></svg>"}, {"name": "Power BI", "key": "powerbi", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><rect width=\"24\" height=\"24\" rx=\"5\" fill=\"#1E1E1E\"/><rect x=\"4\" y=\"13\" width=\"4\" height=\"7\" rx=\"1\" fill=\"#F2C811\"/><rect x=\"10\" y=\"8\" width=\"4\" height=\"12\" rx=\"1\" fill=\"#F2C811\"/><rect x=\"16\" y=\"4\" width=\"4\" height=\"16\" rx=\"1\" fill=\"#F2C811\"/></svg>"}, {"name": "Tableau", "key": "tableau", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\"><path fill=\"#E8762D\" d=\"M11 2h2v4h-2zM11 18h2v4h-2zM2 11h4v2H2zM18 11h4v2h-4z\"/><path fill=\"#5B879B\" d=\"M5 6h2v3H5zM17 6h2v3h-2zM5 15h2v3H5zM17 15h2v3h-2z\"/><path fill=\"#1F4570\" d=\"M10 6h4v12h-4zM6 10h12v4H6z\"/></svg>"}]}, {"category": "Machine Learning", "badge": "85%", "skills": [{"name": "Scikit-learn", "key": "scikit", "svg": "<svg viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><path fill=\"#F89939\" d=\"M98.18 88.13c15.63-15.62 18.23-38.36 5.8-50.78-12.43-12.42-35.17-9.82-50.8 5.8-15.63 15.62-11.11 45.48-5.8 50.78 4.29 4.29 35.17 9.82 50.8-5.8Z\"/><path fill=\"#3499CD\" d=\"M34.04 65.56c-9.07-9.06-22.27-10.57-29.48-3.37-7.21 7.21-5.7 20.4 3.37 29.46 9.07 9.07 26.4 6.44 29.48 3.37 2.49-2.49 5.71-20.4-3.37-29.46Z\"/><ellipse cx=\"64\" cy=\"64\" rx=\"14\" ry=\"14\" fill=\"#FFFFFF\" fill-opacity=\"0.95\"/></svg>"}, {"name": "Regression", "key": "stats", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><path d=\"M3 19h18\" stroke=\"#64748B\" stroke-width=\"1.5\"/><path d=\"M4 16c3-1 5-11 8-11s5 10 8 11\" stroke=\"#FACC15\" stroke-width=\"2\" stroke-linecap=\"round\"/><circle cx=\"12\" cy=\"5\" r=\"1.8\" fill=\"#00F2FE\"/></svg>"}, {"name": "Classification", "key": "eda", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><rect x=\"3\" y=\"12\" width=\"4\" height=\"8\" rx=\"1\" fill=\"#22D3EE\"/><rect x=\"9.5\" y=\"7\" width=\"4\" height=\"13\" rx=\"1\" fill=\"#38BDF8\"/><rect x=\"16\" y=\"3\" width=\"4\" height=\"17\" rx=\"1\" fill=\"#A855F7\"/><path d=\"M4 10 L11 5 L18 2\" stroke=\"#FACC15\" stroke-width=\"1.8\" stroke-linecap=\"round\"/></svg>"}, {"name": "Clustering", "key": "stats", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><path d=\"M3 19h18\" stroke=\"#64748B\" stroke-width=\"1.5\"/><path d=\"M4 16c3-1 5-11 8-11s5 10 8 11\" stroke=\"#FACC15\" stroke-width=\"2\" stroke-linecap=\"round\"/><circle cx=\"12\" cy=\"5\" r=\"1.8\" fill=\"#00F2FE\"/></svg>"}]}, {"category": "Deep Learning", "badge": "82%", "skills": [{"name": "TensorFlow", "key": "tensorflow", "svg": "<svg class=\"skill-brand-svg\" viewBox=\"58 50 150 168\" width=\"22\" height=\"22\"><polygon points=\"66.03 95.86 130.5 59.02 130.5 210 104.74 195.04 104.74 106.85 65.94 129.27 66.03 95.86\" fill=\"#FFA000\"/><polygon points=\"200.76 95.86 136.29 59.02 136.29 210 162.05 195.04 162.05 152.57 181.5 163.82 181.39 134.77 162.05 123.72 162.05 106.85 200.85 129.27 200.76 95.86\" fill=\"#FF6F00\"/></svg>"}, {"name": "Keras", "key": "keras", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#D00000\"><rect width=\"24\" height=\"24\" rx=\"4\" fill=\"#D00000\"/><path d=\"M6 5h2.5v6.5L14 5h3l-6 6.8L17.5 19H14l-5.5-6.5V19H6V5z\" fill=\"#FFFFFF\"/></svg>"}, {"name": "Neural Networks", "key": "neural", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\" stroke=\"#EC4899\" stroke-width=\"1.8\"><circle cx=\"5\" cy=\"6\" r=\"2.5\"/><circle cx=\"5\" cy=\"18\" r=\"2.5\"/><circle cx=\"12\" cy=\"12\" r=\"2.5\"/><circle cx=\"19\" cy=\"6\" r=\"2.5\"/><circle cx=\"19\" cy=\"18\" r=\"2.5\"/><line x1=\"7.5\" y1=\"6\" x2=\"9.5\" y2=\"12\"/><line x1=\"7.5\" y1=\"18\" x2=\"9.5\" y2=\"12\"/><line x1=\"14.5\" y1=\"12\" x2=\"16.5\" y2=\"6\"/><line x1=\"14.5\" y1=\"12\" x2=\"16.5\" y2=\"18\"/></svg>"}, {"name": "CNN", "key": "cnn", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\" stroke=\"#00F2FE\" stroke-width=\"1.8\"><rect x=\"3\" y=\"3\" width=\"18\" height=\"18\" rx=\"3\"/><circle cx=\"8.5\" cy=\"8.5\" r=\"1.5\" fill=\"#00F2FE\"/><path d=\"M21 15l-5-5L5 21\"/></svg>"}, {"name": "PyTorch", "key": "pytorch", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#EE4C2C\"><path d=\"M12.7 2.1a1 1 0 0 0-1.4 0L8.6 4.8a8.5 8.5 0 1 0 10.5 4.3 1 1 0 1 0-1.8.8 6.5 6.5 0 1 1-7.8-3.2l1.9-1.9a1 1 0 0 0 .3-.7zm2.3 4.9a1.5 1.5 0 1 0 1.5 1.5 1.5 1.5 0 0 0-1.5-1.5z\"/></svg>"}]}, {"category": "Databases", "badge": "85%", "skills": [{"name": "SQL", "key": "sql", "svg": "<svg width=\"22\" height=\"22\" viewBox=\"0 0 128 128\" xmlns=\"http://www.w3.org/2000/svg\"><defs><linearGradient id=\"sqlBrandCylinder\" x1=\"0%\" y1=\"0%\" x2=\"100%\" y2=\"0%\"><stop offset=\"0%\" stop-color=\"#005ba1\"/><stop offset=\"30%\" stop-color=\"#0071c8\"/><stop offset=\"52%\" stop-color=\"#0078d4\"/><stop offset=\"100%\" stop-color=\"#004e8c\"/></linearGradient></defs><path fill=\"url(#sqlBrandCylinder)\" d=\"M64 36.55c-25.17 0-45.58-7.11-45.58-16.5v87.89c0 9.03 20.06 16.36 44.94 16.5H64c25.17 0 45.58-7.11 45.58-16.5v-87.89c0 9.17-20.41 16.5-45.58 16.5z\"/><path fill=\"#e8e8e8\" d=\"M109.58 20.05c0 9.17-20.41 16.5-45.58 16.5s-45.58-7.11-45.58-16.5c0-9.39 20.41-16.5 45.58-16.5s45.58 7.11 45.58 16.5z\"/><path fill=\"#50e6ff\" d=\"M98.99 18.7c0 5.83-15.72 10.52-34.99 10.52S29.01 24.53 29.01 18.7C29.01 12.87 44.73 8.25 64 8.25s34.99 4.69 34.99 10.45z\"/><path fill=\"#198ab3\" d=\"M64 21.33a82.2 82.2 0 0 0-27.66 4.06A81.2 81.2 0 0 0 64 29.23a79.3 79.3 0 0 0 27.66-4.13A84.3 84.3 0 0 0 64 21.33z\"/><path class=\"keep-white\" fill=\"#ffffff\" d=\"M91.734 81.066V56.891h-6.402v29.367h17.496v-5.192ZM40.961 69.191a13.064 13.064 0 0 1-3.629-2.203 3.13 3.13 0 0 1-.852-2.277 2.418 2.418 0 0 1 1.067-2.133 4.847 4.847 0 0 1 2.988-.855 11.533 11.533 0 0 1 7.11 2.062v-6.113a18.236 18.236 0 0 0-7.11-1.137 11.67 11.67 0 0 0-7.754 2.414 7.68 7.68 0 0 0-2.984 6.332c0 3.625 2.273 6.469 7.11 8.602 1.57.668 3.05 1.527 4.41 2.562a2.982 2.982 0 0 1 1.066 2.274c0 .879-.426 1.699-1.137 2.207a5.786 5.786 0 0 1-3.203.781 11.801 11.801 0 0 1-7.75-2.988v6.613a15.411 15.411 0 0 0 7.61 1.707c2.98.176 5.933-.648 8.39-2.348a7.681 7.681 0 0 0 2.348-6.468 7.458 7.458 0 0 0-1.778-4.977 17.225 17.225 0 0 0-5.902-4.055Zm37.262 11.305a16.634 16.634 0 0 0 2.347-8.957A16.509 16.509 0 0 0 78.223 64a12.87 12.87 0 0 0-4.977-5.332 14.228 14.228 0 0 0-7.113-1.852 15.015 15.015 0 0 0-7.68 1.922A13.217 13.217 0 0 0 53.262 64a17.48 17.48 0 0 0-1.848 8.105 16.06 16.06 0 0 0 1.707 7.114 12.526 12.526 0 0 0 4.906 5.261 14.679 14.679 0 0 0 7.11 2.133l6.117 7.11h8.605l-8.75-7.82a12.736 12.736 0 0 0 7.114-5.407Zm-7.114-1.777a6.673 6.673 0 0 1-5.402 2.488 6.538 6.538 0 0 1-5.406-2.559 10.842 10.842 0 0 1-2.063-7.109 10.903 10.903 0 0 1 2.063-7.113 7.104 7.104 0 0 1 5.547-2.63 6.181 6.181 0 0 1 5.336 2.63 11.533 11.533 0 0 1 1.918 7.113 10.353 10.353 0 0 1-1.993 7.18Z\"/></svg>"}, {"name": "MySQL", "key": "mysql", "svg": "<svg width=\"22\" height=\"22\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><path fill=\"#00618A\" d=\"M117.688 98.242c-6.973-.191-12.297.461-16.852 2.379-1.293.547-3.355.559-3.566 2.18.711.746.82 1.859 1.387 2.777 1.086 1.754 2.922 4.113 4.559 5.352 1.789 1.348 3.633 2.793 5.551 3.961 3.414 2.082 7.223 3.27 10.504 5.352 1.938 1.23 3.859 2.777 5.75 4.164.934.684 1.563 1.75 2.773 2.18v-.195c-.637-.812-.801-1.93-1.387-2.777l-2.578-2.578c-2.52-3.344-5.719-6.281-9.117-8.719-2.711-1.949-8.781-4.578-9.91-7.73l-.199-.199c1.922-.219 4.172-.914 5.949-1.391 2.98-.797 5.645-.59 8.719-1.387l4.164-1.187v-.793c-1.555-1.594-2.664-3.707-4.359-5.152-4.441-3.781-9.285-7.555-14.273-10.703-2.766-1.746-6.184-2.883-9.117-4.363-.988-.496-2.719-.758-3.371-1.586-1.539-1.961-2.379-4.449-3.566-6.738-2.488-4.793-4.93-10.023-7.137-15.066-1.504-3.437-2.484-6.828-4.359-9.91-9-14.797-18.687-23.73-33.695-32.508-3.195-1.867-7.039-2.605-11.102-3.57l-6.543-.395c-1.332-.555-2.715-2.184-3.965-2.977C16.977 3.52 4.223-3.312.539 5.672-1.785 11.34 4.016 16.871 6.09 19.746c1.457 2.012 3.32 4.273 4.359 6.539.688 1.492.805 2.984 1.391 4.559 1.438 3.883 2.695 8.109 4.559 11.695.941 1.816 1.98 3.727 3.172 5.352.727.996 1.98 1.438 2.18 2.973-1.227 1.715-1.297 4.375-1.984 6.543-3.098 9.77-1.926 21.91 2.578 29.137 1.383 2.223 4.641 6.98 9.117 5.156 3.918-1.598 3.043-6.539 4.164-10.902.254-.988.098-1.715.594-2.379v.199l3.57 7.133c2.641 4.254 7.324 8.699 11.297 11.699 2.059 1.555 3.68 4.242 6.344 5.152v-.199h-.199c-.516-.805-1.324-1.137-1.98-1.781-1.551-1.523-3.277-3.414-4.559-5.156-3.613-4.902-6.805-10.27-9.711-15.855-1.391-2.668-2.598-5.609-3.77-8.324-.453-1.047-.445-2.633-1.387-3.172-1.281 1.988-3.172 3.598-4.164 5.945-1.582 3.754-1.789 8.336-2.375 13.082-.348.125-.195.039-.398.199-2.762-.668-3.73-3.508-4.758-5.949-2.594-6.164-3.078-16.09-.793-23.191.59-1.836 3.262-7.617 2.18-9.316-.516-1.691-2.219-2.672-3.172-3.965-1.18-1.598-2.355-3.703-3.172-5.551-2.125-4.805-3.113-10.203-5.352-15.062-1.07-2.324-2.875-4.676-4.359-6.738-1.645-2.289-3.484-3.977-4.758-6.742-.453-.984-1.066-2.559-.398-3.566.215-.684.516-.969 1.191-1.191 1.148-.887 4.352.297 5.547.793 3.18 1.32 5.832 2.578 8.527 4.363 1.289.855 2.598 2.512 4.16 2.973h1.785c2.789.641 5.914.195 8.523.988 4.609 1.402 8.738 3.582 12.488 5.949 11.422 7.215 20.766 17.48 27.156 29.734 1.027 1.973 1.473 3.852 2.379 5.945 1.824 4.219 4.125 8.559 5.941 12.688 1.816 4.113 3.582 8.27 6.148 11.695 1.348 1.801 6.551 2.766 8.918 3.766 1.66.699 4.379 1.43 5.949 2.379 3 1.809 5.906 3.965 8.723 5.945 1.402.992 5.73 3.168 5.945 4.957zm-88.605-75.52c-1.453-.027-2.48.156-3.566.395v.199h.195c.695 1.422 1.918 2.34 2.777 3.566l1.98 4.164.199-.195c1.227-.867 1.789-2.25 1.781-4.363-.492-.52-.562-1.164-.992-1.785-.562-.824-1.66-1.289-2.375-1.98zm0 0\"/></svg>"}, {"name": "SQLite", "key": "sqlite", "svg": "<svg width=\"22\" height=\"22\" viewBox=\"0 0 128 128\" xmlns=\"http://www.w3.org/2000/svg\"><defs><linearGradient id=\"sqlite-original-a\" x1=\"-15.615\" x2=\"-6.741\" y1=\"-9.108\" y2=\"-9.108\" gradientTransform=\"rotate(90 -90.486 64.634) scale(9.2712)\" gradientUnits=\"userSpaceOnUse\"><stop stop-color=\"#95d7f4\" offset=\"0\"/><stop stop-color=\"#0f7fcc\" offset=\".92\"/><stop stop-color=\"#0f7fcc\" offset=\"1\"/></linearGradient></defs><path d=\"M69.5 99.176c-.059-.73-.094-1.2-.094-1.2S67.2 83.087 64.57 78.642c-.414-.707.043-3.594 1.207-7.88.68 1.169 3.54 6.192 4.118 7.81.648 1.824.78 2.347.78 2.347s-1.57-8.082-4.144-12.797a162.286 162.286 0 012.004-6.265c.973 1.71 3.313 5.859 3.828 7.3.102.293.192.543.27.774.023-.137.05-.274.074-.414-.59-2.504-1.75-6.86-3.336-10.082 3.52-18.328 15.531-42.824 27.84-53.754H16.9c-5.387 0-9.789 4.406-9.789 9.789v88.57c0 5.383 4.406 9.789 9.79 9.789h52.897a118.657 118.657 0 01-.297-14.652\" fill=\"#0b7fcc\"/><path d=\"M65.777 70.762c.68 1.168 3.54 6.188 4.117 7.809.649 1.824.781 2.347.781 2.347s-1.57-8.082-4.144-12.797a164.535 164.535 0 012.004-6.27c.887 1.567 2.922 5.169 3.652 6.872l.082-.961c-.648-2.496-1.633-5.766-2.898-8.328 3.242-16.871 13.68-38.97 24.926-50.898H16.899a6.94 6.94 0 00-6.934 6.933v82.11c17.527-6.731 38.664-12.88 56.855-12.614-.672-2.605-1.441-4.96-2.25-6.324-.414-.707.043-3.597 1.207-7.879\" fill=\"url(#sqlite-original-a)\"/><path d=\"M115.95 2.781c-5.5-4.906-12.164-2.933-18.734 2.899a44.347 44.347 0 00-2.914 2.859c-11.25 11.926-21.684 34.023-24.926 50.895 1.262 2.563 2.25 5.832 2.894 8.328.168.64.32 1.242.442 1.754.285 1.207.437 1.996.437 1.996s-.101-.383-.515-1.582c-.078-.23-.168-.484-.27-.773-.043-.125-.105-.274-.172-.434-.734-1.703-2.765-5.305-3.656-6.867-.762 2.25-1.437 4.36-2.004 6.265 2.578 4.715 4.149 12.797 4.149 12.797s-.137-.523-.782-2.347c-.578-1.621-3.441-6.64-4.117-7.809-1.164 4.281-1.625 7.172-1.207 7.88.809 1.362 1.574 3.722 2.25 6.323 1.524 5.867 2.586 13.012 2.586 13.012s.031.469.094 1.2a118.653 118.653 0 00.297 14.651c.504 6.11 1.453 11.363 2.664 14.172l.828-.449c-1.781-5.535-2.504-12.793-2.188-21.156.48-12.793 3.422-28.215 8.856-44.289 9.191-24.27 21.938-43.738 33.602-53.035-10.633 9.602-25.023 40.684-29.332 52.195-4.82 12.891-8.238 24.984-10.301 36.574 3.55-10.863 15.047-15.53 15.047-15.53s5.637-6.958 12.227-16.888c-3.95.903-10.43 2.442-12.598 3.352-3.2 1.344-4.067 1.8-4.067 1.8s10.371-6.312 19.27-9.171c12.234-19.27 25.562-46.648 12.141-58.621\" fill=\"#003956\"/></svg>"}, {"name": "PostgreSQL", "key": "postgresql", "svg": "<svg width=\"22\" height=\"22\" xmlns=\"http://www.w3.org/2000/svg\" viewBox=\"0 0 128 128\"><path d=\"M93.809 92.112c.785-6.533.55-7.492 5.416-6.433l1.235.108c3.742.17 8.637-.602 11.513-1.938 6.191-2.873 9.861-7.668 3.758-6.409-13.924 2.873-14.881-1.842-14.881-1.842 14.703-21.815 20.849-49.508 15.543-56.287-14.47-18.489-39.517-9.746-39.936-9.52l-.134.025c-2.751-.571-5.83-.912-9.289-.968-6.301-.104-11.082 1.652-14.709 4.402 0 0-44.683-18.409-42.604 23.151.442 8.841 12.672 66.898 27.26 49.362 5.332-6.412 10.484-11.834 10.484-11.834 2.558 1.699 5.622 2.567 8.834 2.255l.249-.212c-.078.796-.044 1.575.099 2.497-3.757 4.199-2.653 4.936-10.166 6.482-7.602 1.566-3.136 4.355-.221 5.084 3.535.884 11.712 2.136 17.238-5.598l-.22.882c1.474 1.18 1.375 8.477 1.583 13.69.209 5.214.558 10.079 1.621 12.948 1.063 2.868 2.317 10.256 12.191 8.14 8.252-1.764 14.561-4.309 15.136-27.985\"/><path d=\"M75.458 125.256c-4.367 0-7.211-1.689-8.938-3.32-2.607-2.46-3.641-5.629-4.259-7.522l-.267-.79c-1.244-3.358-1.666-8.193-1.916-14.419-.038-.935-.064-1.898-.093-2.919-.021-.747-.047-1.684-.085-2.664a18.8 18.8 0 01-4.962 1.568c-3.079.526-6.389.356-9.84-.507-2.435-.609-4.965-1.871-6.407-3.82-4.203 3.681-8.212 3.182-10.396 2.453-3.853-1.285-7.301-4.896-10.542-11.037-2.309-4.375-4.542-10.075-6.638-16.943-3.65-11.96-5.969-24.557-6.175-28.693C4.292 23.698 7.777 14.44 15.296 9.129 27.157.751 45.128 5.678 51.68 7.915c4.402-2.653 9.581-3.944 15.433-3.851 3.143.051 6.136.327 8.916.823 2.9-.912 8.628-2.221 15.185-2.139 12.081.144 22.092 4.852 28.949 13.615 4.894 6.252 2.474 19.381.597 26.651-2.642 10.226-7.271 21.102-12.957 30.57 1.544.011 3.781-.174 6.961-.831 6.274-1.295 8.109 2.069 8.607 3.575 1.995 6.042-6.677 10.608-9.382 11.864-3.466 1.609-9.117 2.589-13.745 2.377l-.202-.013-1.216-.107-.12 1.014-.116.991c-.311 11.999-2.025 19.598-5.552 24.619-3.697 5.264-8.835 6.739-13.361 7.709-1.544.33-2.947.474-4.219.474zm-9.19-43.671c2.819 2.256 3.066 6.501 3.287 14.434.028.99.054 1.927.089 2.802.106 2.65.355 8.855 1.327 11.477.137.371.26.747.39 1.146 1.083 3.316 1.626 4.979 6.309 3.978 3.931-.843 5.952-1.599 7.534-3.851 2.299-3.274 3.585-9.86 3.821-19.575l4.783.116-4.75-.57.14-1.186c.455-3.91.783-6.734 3.396-8.602 2.097-1.498 4.486-1.353 6.389-1.01-2.091-1.58-2.669-3.433-2.823-4.193l-.399-1.965 1.121-1.663c6.457-9.58 11.781-21.354 14.609-32.304 2.906-11.251 2.02-17.226 1.134-18.356-11.729-14.987-32.068-8.799-34.192-8.097l-.359.194-1.8.335-.922-.191c-2.542-.528-5.366-.82-8.393-.869-4.756-.08-8.593 1.044-11.739 3.431l-2.183 1.655-2.533-1.043c-5.412-2.213-21.308-6.662-29.696-.721-4.656 3.298-6.777 9.76-6.305 19.207.156 3.119 2.275 14.926 5.771 26.377 4.831 15.825 9.221 21.082 11.054 21.693.32.108 1.15-.537 1.976-1.529a270.708 270.708 0 0110.694-12.07l2.77-2.915 3.349 2.225c1.35.897 2.839 1.406 4.368 1.502l7.987-6.812-1.157 11.808c-.026.265-.039.626.065 1.296l.348 2.238-1.51 1.688-.174.196 4.388 2.025 1.836-2.301z\"/><path fill=\"#336791\" d=\"M115.731 77.44c-13.925 2.873-14.882-1.842-14.882-1.842 14.703-21.816 20.849-49.51 15.545-56.287C101.924.823 76.875 9.566 76.457 9.793l-.135.024c-2.751-.571-5.83-.911-9.291-.967-6.301-.103-11.08 1.652-14.707 4.402 0 0-44.684-18.408-42.606 23.151.442 8.842 12.672 66.899 27.26 49.363 5.332-6.412 10.483-11.834 10.483-11.834 2.559 1.699 5.622 2.567 8.833 2.255l.25-.212c-.078.796-.042 1.575.1 2.497-3.758 4.199-2.654 4.936-10.167 6.482-7.602 1.566-3.136 4.355-.22 5.084 3.534.884 11.712 2.136 17.237-5.598l-.221.882c1.473 1.18 2.507 7.672 2.334 13.557-.174 5.885-.29 9.926.871 13.082 1.16 3.156 2.316 10.256 12.192 8.14 8.252-1.768 12.528-6.351 13.124-13.995.422-5.435 1.377-4.631 1.438-9.49l.767-2.3c.884-7.367.14-9.743 5.225-8.638l1.235.108c3.742.17 8.639-.602 11.514-1.938 6.19-2.871 9.861-7.667 3.758-6.408z\"/><path fill=\"#fff\" d=\"M75.957 122.307c-8.232 0-10.84-6.519-11.907-9.185-1.562-3.907-1.899-19.069-1.551-31.503a1.59 1.59 0 011.64-1.55 1.594 1.594 0 011.55 1.639c-.401 14.341.168 27.337 1.324 30.229 1.804 4.509 4.54 8.453 12.275 6.796 7.343-1.575 10.093-4.359 11.318-11.46.94-5.449 2.799-20.951 3.028-24.01a1.593 1.593 0 011.71-1.472 1.597 1.597 0 011.472 1.71c-.239 3.185-2.089 18.657-3.065 24.315-1.446 8.387-5.185 12.191-13.794 14.037-1.463.313-2.792.453-4 .454zM31.321 90.466a6.71 6.71 0 01-2.116-.35c-5.347-1.784-10.44-10.492-15.138-25.885-3.576-11.717-5.842-23.947-6.041-27.922-.589-11.784 2.445-20.121 9.02-24.778 13.007-9.216 34.888-.44 35.813-.062a1.596 1.596 0 01-1.207 2.955c-.211-.086-21.193-8.492-32.768-.285-5.622 3.986-8.203 11.392-7.672 22.011.167 3.349 2.284 15.285 5.906 27.149 4.194 13.742 8.967 22.413 13.096 23.79.648.216 2.62.873 5.439-2.517A245.272 245.272 0 0145.88 73.046a1.596 1.596 0 012.304 2.208c-.048.05-4.847 5.067-10.077 11.359-2.477 2.979-4.851 3.853-6.786 3.853zm69.429-13.445a1.596 1.596 0 01-1.322-2.487c14.863-22.055 20.08-48.704 15.612-54.414-5.624-7.186-13.565-10.939-23.604-11.156-7.433-.16-13.341 1.738-14.307 2.069l-.243.099c-.971.305-1.716-.227-1.997-.849a1.6 1.6 0 01.631-2.025c.046-.027.192-.089.429-.176l-.021.006.021-.007c1.641-.601 7.639-2.4 15.068-2.315 11.108.118 20.284 4.401 26.534 12.388 2.957 3.779 2.964 12.485.019 23.887-3.002 11.625-8.651 24.118-15.497 34.277-.306.457-.81.703-1.323.703zm.76 10.21c-2.538 0-4.813-.358-6.175-1.174-1.4-.839-1.667-1.979-1.702-2.584-.382-6.71 3.32-7.878 5.208-8.411-.263-.398-.637-.866-1.024-1.349-1.101-1.376-2.609-3.26-3.771-6.078-.182-.44-.752-1.463-1.412-2.648-3.579-6.418-11.026-19.773-6.242-26.612 2.214-3.165 6.623-4.411 13.119-3.716C97.6 28.837 88.5 10.625 66.907 10.271c-6.494-.108-11.82 1.889-15.822 5.93-8.96 9.049-8.636 25.422-8.631 25.586a1.595 1.595 0 11-3.19.084c-.02-.727-.354-17.909 9.554-27.916C53.455 9.272 59.559 6.96 66.96 7.081c13.814.227 22.706 7.25 27.732 13.101 5.479 6.377 8.165 13.411 8.386 15.759.165 1.746-1.088 2.095-1.341 2.147l-.576.013c-6.375-1.021-10.465-.312-12.156 2.104-3.639 5.201 3.406 17.834 6.414 23.229.768 1.376 1.322 2.371 1.576 2.985.988 2.396 2.277 4.006 3.312 5.3.911 1.138 1.7 2.125 1.982 3.283.131.23 1.99 2.98 13.021.703 2.765-.57 4.423-.083 4.93 1.45.997 3.015-4.597 6.532-7.694 7.97-2.775 1.29-7.204 2.106-11.036 2.106zm-4.696-4.021c.35.353 2.101.962 5.727.806 3.224-.138 6.624-.839 8.664-1.786 2.609-1.212 4.351-2.567 5.253-3.492l-.5.092c-7.053 1.456-12.042 1.262-14.828-.577a6.162 6.162 0 01-.54-.401c-.302.119-.581.197-.78.253-1.58.443-3.214.902-2.996 5.105zm-45.562 8.915c-1.752 0-3.596-.239-5.479-.71-1.951-.488-5.24-1.957-5.19-4.37.057-2.707 3.994-3.519 5.476-3.824 5.354-1.103 5.703-1.545 7.376-3.67.488-.619 1.095-1.39 1.923-2.314 1.229-1.376 2.572-2.073 3.992-2.073.989 0 1.8.335 2.336.558 1.708.708 3.133 2.42 3.719 4.467.529 1.847.276 3.625-.71 5.006-3.237 4.533-7.886 6.93-13.443 6.93zm-7.222-4.943c.481.372 1.445.869 2.518 1.137 1.631.408 3.213.615 4.705.615 4.546 0 8.196-1.882 10.847-5.594.553-.774.387-1.757.239-2.274-.31-1.083-1.08-2.068-1.873-2.397-.43-.178-.787-.314-1.115-.314-.176 0-.712 0-1.614 1.009a41.146 41.146 0 00-1.794 2.162c-2.084 2.646-3.039 3.544-9.239 4.821-1.513.31-2.289.626-2.674.835zm12.269-7.36a1.596 1.596 0 01-1.575-1.354 8.218 8.218 0 01-.08-.799c-4.064-.076-7.985-1.82-10.962-4.926-3.764-3.927-5.477-9.368-4.699-14.927.845-6.037.529-11.366.359-14.229-.047-.796-.081-1.371-.079-1.769.003-.505.013-1.844 4.489-4.113 1.592-.807 4.784-2.215 8.271-2.576 5.777-.597 9.585 1.976 10.725 7.246 3.077 14.228.244 20.521-1.825 25.117-.385.856-.749 1.664-1.04 2.447l-.257.69c-1.093 2.931-2.038 5.463-1.748 7.354a1.595 1.595 0 01-1.335 1.819l-.244.02zM42.464 42.26l.062 1.139c.176 2.974.504 8.508-.384 14.86-.641 4.585.759 9.06 3.843 12.276 2.437 2.542 5.644 3.945 8.94 3.945h.068c.369-1.555.982-3.197 1.642-4.966l.255-.686c.329-.884.714-1.74 1.122-2.646 1.991-4.424 4.47-9.931 1.615-23.132-.565-2.615-1.936-4.128-4.189-4.627-4.628-1.022-11.525 2.459-12.974 3.837zm9.63-.677c-.08.564 1.033 2.07 2.485 2.271 1.449.203 2.689-.975 2.768-1.539.079-.564-1.033-1.186-2.485-1.388-1.451-.202-2.691.092-2.768.656zm2.818 2.826l-.407-.028c-.9-.125-1.81-.692-2.433-1.518-.219-.29-.576-.852-.505-1.354.101-.736.999-1.177 2.4-1.177.313 0 .639.023.967.069.766.106 1.477.327 2.002.62.91.508.977 1.075.936 1.368-.112.813-1.405 2.02-2.96 2.02zm-2.289-2.732c.045.348.907 1.496 2.029 1.651l.261.018c1.036 0 1.81-.815 1.901-1.082-.096-.182-.762-.634-2.025-.81a5.823 5.823 0 00-.821-.059c-.812 0-1.243.183-1.345.282zm43.605-1.245c.079.564-1.033 2.07-2.484 2.272-1.45.202-2.691-.975-2.771-1.539-.076-.564 1.036-1.187 2.486-1.388 1.45-.203 2.689.092 2.769.655zm-2.819 2.56c-1.396 0-2.601-1.086-2.7-1.791-.115-.846 1.278-1.489 2.712-1.688.316-.044.629-.066.93-.066 1.238 0 2.058.363 2.14.949.053.379-.238.964-.739 1.492-.331.347-1.026.948-1.973 1.079l-.37.025zm.943-3.013c-.276 0-.564.021-.856.061-1.441.201-2.301.779-2.259 1.089.048.341.968 1.332 2.173 1.332l.297-.021c.787-.109 1.378-.623 1.66-.919.443-.465.619-.903.598-1.052-.028-.198-.56-.49-1.613-.49zm3.965 32.843a1.594 1.594 0 01-1.324-2.483c3.398-5.075 2.776-10.25 2.175-15.255-.257-2.132-.521-4.337-.453-6.453.07-2.177.347-3.973.614-5.71.317-2.058.617-4.002.493-6.31a1.595 1.595 0 113.186-.172c.142 2.638-.197 4.838-.525 6.967-.253 1.643-.515 3.342-.578 5.327-.061 1.874.178 3.864.431 5.97.64 5.322 1.365 11.354-2.691 17.411a1.596 1.596 0 01-1.328.708z\"/></svg>"}]}, {"category": "Tools", "badge": "85%", "skills": [{"name": "Microsoft Excel", "key": "excel", "svg": "<svg class=\"skill-brand-svg excel-pill-svg\" data-brand=\"excel\" viewBox=\"0 17.9 512 476.2\" width=\"22\" height=\"22\"><defs><linearGradient id=\"excel-tile-grad-pill\" x1=\"45.5\" x2=\"216.4\" y1=\"108\" y2=\"404\" gradientUnits=\"userSpaceOnUse\"><stop offset=\"0%\" stop-color=\"#18884F\"/><stop offset=\"0.5\" stop-color=\"#117E43\"/><stop offset=\"1\" stop-color=\"#0B6631\"/></linearGradient></defs><path d=\"m321.5 244.1-202.4-35.7v263.9c0 12.1 9.8 21.8 21.8 21.8h349.3c12.1 0 21.8-9.8 21.8-21.8v-97.2z\" fill=\"#0D5329\"/><path d=\"M321.5 17.9H140.9c-12.1 0-21.8 9.8-21.8 21.8v97.2L321.5 256l107.2 35.7L512 256V136.9z\" fill=\"#187B44\"/><path d=\"M119.1 136.9h202.4V256H119.1z\" fill=\"#107C41\"/><path d=\"M490.2 17.9H321.5V137H512V39.7c0-12.1-9.8-21.8-21.8-21.8\" fill=\"#1E8E4F\"/><path d=\"M321.5 256H512v119.1H321.5z\" fill=\"#107C41\"/><path d=\"M21.8 125h218.3c12.1 0 21.8 9.8 21.8 21.8v218.3c0 12.1-9.8 21.8-21.8 21.8H21.8C9.8 387 0 377.2 0 365.2V146.8c0-12 9.8-21.8 21.8-21.8\" fill=\"url(#excel-tile-grad-pill)\"/><path class=\"keep-white\" data-keep-white=\"true\" d=\"m67.6 326.9 45.9-71.1L71.4 185h33.8l23 45.2c2.1 4.3 3.6 7.5 4.4 9.6h.3c1.5-3.4 3.1-6.8 4.8-10l24.5-44.8h31.1l-43.1 70.3 44.2 71.5h-33.1l-26.5-49.7c-1.2-2.1-2.3-4.3-3.2-6.6h-.4c-.8 2.3-1.8 4.4-3.1 6.4l-27.3 49.9z\" fill=\"#FFFFFF\"/></svg>"}, {"name": "Jupyter Notebook", "key": "jupyter", "svg": "<svg class=\"skill-brand-svg jupyter-pill-svg\" data-brand=\"jupyter\" viewBox=\"0 0 128 128\" width=\"22\" height=\"22\"><path class=\"jupyter-dot\" data-jupyter-dot=\"true\" d=\"M109.766 7.281a7.691 7.691 0 01-1.09 4.282 7.583 7.583 0 01-3.262 2.949 7.49 7.49 0 01-4.34.62 7.525 7.525 0 01-3.953-1.913A7.642 7.642 0 0195.137 5a7.606 7.606 0 012.629-3.531 7.509 7.509 0 014.136-1.461 7.51 7.51 0 015.422 1.996 7.627 7.627 0 012.438 5.273zm0 0\" fill=\"#767677\"/><path d=\"M65.758 96.79c-20.098 0-37.649-7.364-46.766-18.267a49.95 49.95 0 0018.102 24.254 49.251 49.251 0 0028.676 9.215 49.279 49.279 0 0028.675-9.215 49.917 49.917 0 0018.094-24.254C103.406 89.426 85.855 96.79 65.758 96.79zm0 0M65.75 25.883c20.098 0 37.652 7.367 46.766 18.265a49.95 49.95 0 00-18.102-24.253 49.27 49.27 0 00-28.672-9.22 49.27 49.27 0 00-28.672 9.22A49.909 49.909 0 0018.97 44.148C28.102 33.27 45.652 25.883 65.75 25.883zm0 0\" fill=\"#F37626\"/><path class=\"jupyter-dot\" data-jupyter-dot=\"true\" d=\"M38.164 117.984a9.671 9.671 0 01-1.371 5.399 9.5 9.5 0 01-9.59 4.504 9.405 9.405 0 01-4.98-2.418 9.671 9.671 0 01-2.809-4.797 9.73 9.73 0 01.313-5.567 9.624 9.624 0 013.328-4.453 9.466 9.466 0 0112.043.688 9.63 9.63 0 013.066 6.648zm0 0\" fill=\"#989798\"/><path class=\"jupyter-dot\" data-jupyter-dot=\"true\" d=\"M21.285 23.418a5.53 5.53 0 01-3.14-.816 5.627 5.627 0 01-2.618-5.672 5.612 5.612 0 011.407-2.95 5.593 5.593 0 012.789-1.664 5.46 5.46 0 013.238.184 5.539 5.539 0 012.586 1.969 5.66 5.66 0 01-.399 7.129 5.557 5.557 0 01-3.867 1.82zm0 0\" fill=\"#6f7070\"/></svg>"}, {"name": "Anaconda", "key": "anaconda", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#44A833\"><circle cx=\"12\" cy=\"12\" r=\"10\" stroke=\"#44A833\" stroke-width=\"2\" fill=\"none\"/><path d=\"M7 12c0-2.8 2.2-5 5-5s5 2.2 5 5-2.2 5-5 5-5-2.2-5-5z\" fill=\"#44A833\"/></svg>"}, {"name": "VS Code", "key": "vscode", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#007ACC\"><path d=\"M17.5 2l-7.7 7.2L5 6 2 7.7v8.6L5 18l4.8-3.2 7.7 7.2L22 20.4V3.6L17.5 2zm-.5 14.5l-5.6-4.5 5.6-4.5v9z\"/></svg>"}]}, {"category": "Version Control", "badge": "85%", "skills": [{"name": "Git", "key": "git", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#F05032\"><path d=\"M21.6 10.9L13.1 2.4a1.7 1.7 0 0 0-2.4 0L8.4 4.7l3 3a1.8 1.8 0 0 1 2.3 2.3l2.9 2.9a1.8 1.8 0 1 1-1.2 1.2l-2.8-2.8v4.5a1.8 1.8 0 1 1-1.7 0v-4.6a1.8 1.8 0 0 1-.9-2.4l-3-3L2.4 10.9a1.7 1.7 0 0 0 0 2.4l8.5 8.5a1.7 1.7 0 0 0 2.4 0l8.3-8.3a1.7 1.7 0 0 0 0-2.6z\"/></svg>"}, {"name": "GitHub", "key": "github", "svg": "<svg class=\"skill-brand-svg github-pill-svg\" data-brand=\"github\" viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"currentColor\"><path fill=\"currentColor\" d=\"M12 0C5.37 0 0 5.37 0 12c0 5.31 3.435 9.795 8.205 11.385.6.105.825-.255.825-.57 0-.285-.015-1.23-.015-2.235-3.015.555-3.795-.735-4.035-1.41-.135-.345-.72-1.41-1.23-1.695-.42-.225-1.02-.78-.015-.795.945-.015 1.62.87 1.845 1.23 1.08 1.815 2.805 1.305 3.495.99.105-.78.42-1.305.765-1.605-2.67-.3-5.46-1.335-5.46-5.925 0-1.305.465-2.385 1.23-3.225-.12-.3-.54-1.53.12-3.18 0 0 1.005-.315 3.3 1.23.96-.27 1.98-.405 3-.405s2.04.135 3 .405c2.295-1.56 3.3-1.23 3.3-1.23.66 1.65.24 2.88.12 3.18.765.84 1.23 1.905 1.23 3.225 0 4.605-2.805 5.625-5.475 5.925.435.375.81 1.095.81 2.22 0 1.605-.015 2.895-.015 3.3 0 .315.225.69.825.57A12.02 12.02 0 0 0 24 12c0-6.63-5.37-12-12-12z\"/></svg>"}]}, {"category": "Deployment & Web Frameworks", "badge": "82%", "skills": [{"name": "Flask", "key": "flask", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"none\"><path d=\"M10 2v5.5l-5.8 11.6A2 2 0 0 0 6 22h12a2 2 0 0 0 1.8-2.9L14 7.5V2h-4z\" fill=\"#0F172A\" stroke=\"#00F2FE\" stroke-width=\"1.8\" stroke-linejoin=\"round\"/><path d=\"M8.5 2h7M7 16h10\" stroke=\"#00F2FE\" stroke-width=\"1.8\" stroke-linecap=\"round\"/><circle cx=\"10\" cy=\"18\" r=\"1\" fill=\"#00F2FE\"/><circle cx=\"14\" cy=\"17\" r=\"1.5\" fill=\"#38BDF8\"/></svg>"}, {"name": "FastAPI", "key": "fastapi", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#009688\"><path d=\"M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm1 14.5l-4-5.5h3V6l4 5.5h-3v5z\"/></svg>"}, {"name": "Streamlit", "key": "streamlit", "svg": "<svg viewBox=\"0 0 24 24\" width=\"22\" height=\"22\" fill=\"#FF4B4B\"><path d=\"M16.673 11.32l6.862-3.618c.233-.136.554.12.442.387L20.463 17.1zm-8.556-.229l3.473-5.187c.203-.328.578-.316.793-.028l7.886 11.75zm-3.375 7.25c-.28 0-.835-.284-.993-.716l-3.72-9.46c-.118-.331.139-.614.48-.464l19.474 10.306c-.149.147-.453.337-.72.334z\"/></svg>"}]}], "education": [{"id": "edu_btech_cse", "degree": "B.Tech in Computer Science & Engineering", "institution": "KMBB College of Engineering and Technology", "timeline": "2023 - 2027", "status": "In Progress", "grade": "In Progress", "color": "cyan", "details": "Affiliated with Biju Patnaik University of Technology (BPUT), Rourkela, Odisha. Deep focus on Algorithms, Data Structures, Database Systems, Artificial Intelligence, and Applied Machine Learning.", "link": ""}, {"id": "edu_higher_secondary", "degree": "Higher Secondary (+2 Science)", "institution": "Dr. Harekrushna Mahatab College, Kupari", "timeline": "2021 - 2023", "status": "Completed", "grade": "First Division: 65%", "color": "blue", "details": "Council of Higher Secondary Education (CHSE), Odisha. Specialization in Physics, Chemistry, Mathematics, and Statistics.", "link": ""}, {"id": "edu_matriculation", "degree": "Matriculation (10th Secondary School)", "institution": "Shakuntala High School, Jirital", "timeline": "2020 - 2021", "status": "Completed", "grade": "Aggregate: 78%", "color": "purple", "details": "Completed secondary schooling under Board of Secondary Education (BSE), Odisha with strong foundations in Mathematics and Science.", "link": ""}], "moreCertificatesDriveUrl": "https://drive.google.com/drive/folders/1rhWWTwEuRvtgEDp8v48kL5W7qvmzBDaY?usp=drive_link", "certificatesDriveFolder": "https://drive.google.com/drive/folders/1rhWWTwEuRvtgEDp8v48kL5W7qvmzBDaY?usp=drive_link", "resumes": [{"id": "resume_ats_live", "title": "Subhankar Giri — Data Scientist & AI/ML Resume", "fileName": "Subhankar_Giri_ATS_Resume_No_Photo.pdf", "filePath": "assets/uploads/resume/Subhankar_Giri_ATS_Resume_No_Photo.pdf", "fileSize": "127.5 KB", "uploadedAt": "15 Nov 2026", "isActive": true}], "experience": [{"id": "exp_ds_intern", "role": "Data Science Intern", "company": "Tech Solutions Inc. (Remote)", "duration": "Dec 2024 - Mar 2025", "icon": "briefcase", "color": "cyan", "bullets": ["Assisted in building custom ETL pipelines parsing JSON web-traffic datasets.", "Reduced processing anomalies by 18% implementing rigorous Pandas validation.", "Automated reports dashboarding KPIs weekly for project stakeholder viewings."]}, {"id": "exp_freelance_analyst", "role": "Freelance Analyst", "company": "Upwork / Fiverr Client Contracts", "duration": "2023 - Present", "icon": "chart", "color": "blue", "bullets": ["Transformed unstructured Excel sheets into premium interactive dashboards in Power BI.", "Designed SQL triggers and custom indices tuning performance on high-load stores.", "Provided cohort metrics analysis for global local-brand retail storefronts."]}, {"id": "exp_personal_ai", "role": "Personal Projects & AI Engineering", "company": "Self-Initiated Deployments", "duration": "Continuous Development", "icon": "rocket", "color": "purple", "bullets": ["Programmed statistical modules calculating confidence metrics on custom genomic tests.", "Maintained Git repositories hosting scripts that parse real-time financial market parameters.", "Deployed web interfaces processing regression computations dynamically in-browser."]}]}'::jsonb, CURRENT_TIMESTAMP)
ON CONFLICT (id) DO UPDATE SET data = EXCLUDED.data, updated_at = CURRENT_TIMESTAMP;


-- =============================================================================
-- Verification Summary Query (Run to inspect total records imported)
-- =============================================================================
SELECT 'projects' AS table_name, count(*) AS total_records FROM projects
UNION ALL SELECT 'project_slides', count(*) FROM project_slides
UNION ALL SELECT 'certificates', count(*) FROM certificates
UNION ALL SELECT 'skill_categories', count(*) FROM skill_categories
UNION ALL SELECT 'skill_items', count(*) FROM skill_items
UNION ALL SELECT 'education', count(*) FROM education
UNION ALL SELECT 'experiences', count(*) FROM experiences
UNION ALL SELECT 'resumes', count(*) FROM resumes
UNION ALL SELECT 'portfolio_state', count(*) FROM portfolio_state;
