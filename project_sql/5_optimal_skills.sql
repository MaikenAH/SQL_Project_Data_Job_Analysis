/***What are the most optimal skills to learn 
(aka it’s in high demand and a high-paying skill) 
for a data analyst?** 

- Identify skills in high demand and associated with 
high average salaries for Data Analyst roles
- Concentrates on positions in the UK and Norway with specified salaries
- Why? Targets skills that offer job security (high demand) 
and financial benefits (high salaries), offering strategic 
insights for career development in data analysis */

WITH top_indemand_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
    INNER JOIN 
        skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN 
        skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        (job_location ILIKE '%United Kingdom%' OR job_location ILIKE '%Norway%') AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id
),
top_paying_skills AS (
    SELECT
        skills_dim.skill_id,
        skills_dim.skills,
        ROUND(AVG(job_postings_fact.salary_year_avg),0) AS average_salary
    FROM job_postings_fact
    INNER JOIN 
        skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN 
        skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        (job_location ILIKE '%United Kingdom%' OR job_location ILIKE '%Norway%') AND
        salary_year_avg IS NOT NULL
    GROUP BY
        skills_dim.skill_id
)
SELECT
    top_indemand_skills.skill_id,
    top_indemand_skills.skills,
    demand_count,
    average_salary
FROM
    top_indemand_skills
INNER JOIN top_paying_skills ON
    top_paying_skills.skill_id = top_indemand_skills.skill_id
ORDER BY 
    demand_count DESC,
    average_salary DESC
LIMIT 25;

-- simplified version 

SELECT
    skills_dim.skill_id,
    skills_dim.skills,
    COUNT(skills_job_dim.job_id) AS demand_count,
    ROUND(AVG(job_postings_fact.salary_year_avg),0) AS average_salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    (job_location ILIKE '%United Kingdom%' OR job_location ILIKE '%Norway%') AND 
    salary_year_avg IS NOT NULL
GROUP BY
    skills_dim.skill_id
ORDER BY
    demand_count DESC,
    average_salary DESC
LIMIT 25;