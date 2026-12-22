/* **What are the top-paying data analyst jobs, 
and what skills are required?** 

- Identify the top 10 highest-paying Data Analyst 
jobs and the specific skills required for these roles.
- Filters for roles with specified salaries that 
are in the UK or Norway
- Why? It provides a detailed look at which 
high-paying jobs demand certain skills, 
helping job seekers understand which skills
to develop that align with top salaries*/ 


WITH top_paying_jobs AS (
    SELECT
        job_id,
        job_title,
        job_location,
        salary_year_avg,
        company_dim.name AS company_name
    FROM 
        job_postings_fact
    LEFT JOIN company_dim ON company_dim.company_id = job_postings_fact.company_id
    WHERE
        job_title_short = 'Data Analyst' AND
        (job_location ILIKE '%Norway%' OR job_location ILIKE '%United Kingdom%') AND 
        salary_year_avg IS NOT NULL 
    ORDER BY 
        salary_year_avg DESC
    LIMIT 10
) 
SELECT 
    top_paying_jobs.*,
    skills_dim.skills
FROM top_paying_jobs
INNER JOIN 
    skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
INNER JOIN 
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY 
    salary_year_avg DESC;

/*Headline insights
Python is the most common skill. It appears in 7 of the 10 roles (70%), and it's the only skill that shows up in both UK and Norway postings.
SQL and Excel tie for second. Each appears in 4 of 10 roles (40%).
Excel is linked to the highest pay. The roles that list Excel 
average about 133,650, mainly because of the top two postings 
(Deutsche Bank at 180,000 and Shell at 156,500). 
The more technical roles that list Python average about 95,300.
Tableau is the main visualisation tool. It appears in 3 roles (30%). 
Looker, Power BI and Matplotlib each appear in 1 or 2.
Cloud and platform skills are spread thinly. BigQuery, GCP, Azure, 
Databricks and SAP each appear only once, so no single cloud platform stands out.

[
  {
    "job_id": 1401033,
    "job_title": "Market Data Lead Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "180000.0",
    "company_name": "Deutsche Bank",
    "skills": "excel"
  },
  {
    "job_id": 1813715,
    "job_title": "Data Architect - Trading and Supply",
    "job_location": "United Kingdom",
    "salary_year_avg": "156500.0",
    "company_name": "Shell",
    "skills": "shell"
  },
  {
    "job_id": 1813715,
    "job_title": "Data Architect - Trading and Supply",
    "job_location": "United Kingdom",
    "salary_year_avg": "156500.0",
    "company_name": "Shell",
    "skills": "express"
  },
  {
    "job_id": 1813715,
    "job_title": "Data Architect - Trading and Supply",
    "job_location": "United Kingdom",
    "salary_year_avg": "156500.0",
    "company_name": "Shell",
    "skills": "excel"
  },
  {
    "job_id": 1813715,
    "job_title": "Data Architect - Trading and Supply",
    "job_location": "United Kingdom",
    "salary_year_avg": "156500.0",
    "company_name": "Shell",
    "skills": "flow"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "sql"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "python"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "jupyter"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "tableau"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "power bi"
  },
  {
    "job_id": 694461,
    "job_title": "Sr Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "118140.0",
    "company_name": "Hasbro",
    "skills": "looker"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "sql"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "python"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "sas"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "excel"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "tableau"
  },
  {
    "job_id": 377642,
    "job_title": "Fraud Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "109000.0",
    "company_name": "esure Group",
    "skills": "sas"
  },
  {
    "job_id": 1315562,
    "job_title": "Project Data Analyst - Operational Excellence",
    "job_location": "United Kingdom",
    "salary_year_avg": "105000.0",
    "company_name": "Syngenta Group",
    "skills": "tableau"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "sql"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "python"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "go"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "bigquery"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "gcp"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "matplotlib"
  },
  {
    "job_id": 742192,
    "job_title": "Data Analyst",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "98500.0",
    "company_name": "Unacast",
    "skills": "git"
  },
  {
    "job_id": 975713,
    "job_title": "Data Analytics lead",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "89100.0",
    "company_name": "Statkraft",
    "skills": "python"
  },
  {
    "job_id": 975713,
    "job_title": "Data Analytics lead",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "89100.0",
    "company_name": "Statkraft",
    "skills": "excel"
  },
  {
    "job_id": 975713,
    "job_title": "Data Analytics lead",
    "job_location": "Oslo, Norway",
    "salary_year_avg": "89100.0",
    "company_name": "Statkraft",
    "skills": "looker"
  },
  {
    "job_id": 150907,
    "job_title": "Senior Scientist, Computational Biology",
    "job_location": "United Kingdom",
    "salary_year_avg": "89100.0",
    "company_name": "Flagship Pioneering, Inc.",
    "skills": "python"
  },
  {
    "job_id": 150907,
    "job_title": "Senior Scientist, Computational Biology",
    "job_location": "United Kingdom",
    "salary_year_avg": "89100.0",
    "company_name": "Flagship Pioneering, Inc.",
    "skills": "go"
  },
  {
    "job_id": 150907,
    "job_title": "Senior Scientist, Computational Biology",
    "job_location": "United Kingdom",
    "salary_year_avg": "89100.0",
    "company_name": "Flagship Pioneering, Inc.",
    "skills": "jupyter"
  },
  {
    "job_id": 150907,
    "job_title": "Senior Scientist, Computational Biology",
    "job_location": "United Kingdom",
    "salary_year_avg": "89100.0",
    "company_name": "Flagship Pioneering, Inc.",
    "skills": "git"
  },
  {
    "job_id": 150907,
    "job_title": "Senior Scientist, Computational Biology",
    "job_location": "United Kingdom",
    "salary_year_avg": "89100.0",
    "company_name": "Flagship Pioneering, Inc.",
    "skills": "unify"
  },
  {
    "job_id": 985232,
    "job_title": "Global IT Data Analytics Solutions Expert",
    "job_location": "United Kingdom",
    "salary_year_avg": "86400.0",
    "company_name": "Campari Group",
    "skills": "python"
  },
  {
    "job_id": 985232,
    "job_title": "Global IT Data Analytics Solutions Expert",
    "job_location": "United Kingdom",
    "salary_year_avg": "86400.0",
    "company_name": "Campari Group",
    "skills": "r"
  },
  {
    "job_id": 985232,
    "job_title": "Global IT Data Analytics Solutions Expert",
    "job_location": "United Kingdom",
    "salary_year_avg": "86400.0",
    "company_name": "Campari Group",
    "skills": "azure"
  },
  {
    "job_id": 985232,
    "job_title": "Global IT Data Analytics Solutions Expert",
    "job_location": "United Kingdom",
    "salary_year_avg": "86400.0",
    "company_name": "Campari Group",
    "skills": "databricks"
  },
  {
    "job_id": 985232,
    "job_title": "Global IT Data Analytics Solutions Expert",
    "job_location": "United Kingdom",
    "salary_year_avg": "86400.0",
    "company_name": "Campari Group",
    "skills": "sap"
  },
  {
    "job_id": 227038,
    "job_title": "Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "77017.5",
    "company_name": "Nominet",
    "skills": "sql"
  },
  {
    "job_id": 227038,
    "job_title": "Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "77017.5",
    "company_name": "Nominet",
    "skills": "python"
  },
  {
    "job_id": 227038,
    "job_title": "Data Analyst",
    "job_location": "United Kingdom",
    "salary_year_avg": "77017.5",
    "company_name": "Nominet",
    "skills": "r"
  }
]

*/

