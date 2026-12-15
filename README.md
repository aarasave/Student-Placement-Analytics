# Student Placement & Career Analytics

An end-to-end data analytics project exploring student placement outcomes, academic performance, internship experience, skills and salary patterns using Python, SQL and Power BI.

## Project Overview

This project analyses a synthetic dataset of 1,000 students to understand patterns associated with placement outcomes and salary.

The workflow covers data generation, data cleaning, exploratory data analysis, SQL analysis and interactive dashboard development.

## Dashboard Preview

![Student Placement Analytics Dashboard](output/charts/placement_dashboard.png)

## Business Questions

The project explores the following questions:

1. How does placement rate vary across CGPA ranges?
2. Is internship experience associated with a higher placement rate?
3. How do placement rates differ across academic branches?
4. How does average salary vary across CGPA ranges?
5. Which skills appear most frequently among placed students?
6. What proportion of students are placed versus not placed?

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Dataset generation, cleaning and analysis |
| Pandas | Data manipulation |
| Matplotlib / Seaborn | Exploratory visualisation |
| SQL (PostgreSQL) | Analytical queries |
| Power BI | Interactive dashboard |
| Google Colab | Python development |
| GitHub | Version control and project documentation |

## Dataset

The project uses a synthetic dataset containing 1,000 student records.

Key fields include:

- Student ID
- CGPA
- Attendance
- Study hours
- Internship experience
- Skills
- Number of projects
- Academic branch
- Placement status
- Salary in LPA

The raw and cleaned datasets are available in the `dataset/` directory.

**Note:** This is a generated dataset, not actual student or institutional placement data.

## Project Workflow

1. Generated a synthetic student placement dataset using Python.
2. Inspected and cleaned the data using Pandas.
3. Performed exploratory data analysis to investigate placement and salary patterns.
4. Prepared SQL queries for placement, internship, branch, skills and salary analysis.
5. Built an interactive Power BI dashboard with KPI cards, charts and slicers.
6. Documented the key findings and limitations.

## Repository Structure

```text
Student-Placement-Analytics/
│
├── dataset/
│   ├── raw/
│   │   └── student_placement_raw.csv
│   └── cleaned/
│       └── student_placement_cleaned.csv
│
├── notebooks/
│   └── placement_analysis.ipynb
│
├── sql/
│   └── placement_analysis.sql
│
├── powerbi/
│   └── Student_Placement_Dashboard.pbix
│
├── output/
│   ├── charts/
│   │   └── placement_dashboard.png
│   └── findings.md
│
└── README.md
```

## Key Findings

- 1,000 student records were analysed.
- 696 students were marked as placed.
- The overall placement rate was 69.60%.
- Average salary among placed students was 8.01 LPA.
- The generated dataset showed a higher placement rate among students with internship experience than those without.
- Web Development, Communication, Machine Learning, Excel and Java were among the most frequent skills in the placed-student skills analysis.

More details are available in [Key Findings](output/findings.md).

## How to Explore the Project

### Python Notebook

Open `notebooks/placement_analysis.ipynb` in Google Colab or Jupyter Notebook.

### SQL Analysis

Import `dataset/cleaned/student_placement_cleaned.csv` into PostgreSQL and run the queries in `sql/placement_analysis.sql`.

### Power BI Dashboard

Download `powerbi/Student_Placement_Dashboard.pbix` and open it using Power BI Desktop.

## Limitations

- The dataset is synthetic and is intended for educational and portfolio demonstration.
- Observed relationships do not establish causation.
- The analysis does not represent actual institutional placement outcomes.
- Skill frequency is not a measure of student proficiency.

## Author

Developed as a data analytics portfolio project using Python, SQL and Power BI.
