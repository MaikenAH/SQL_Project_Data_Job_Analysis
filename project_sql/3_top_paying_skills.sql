/***What are the top skills based on salary?** 
- Look at the average salary associated with 
each skill for Data Analyst positions.
- Focuses on roles with specified salaries, 
regardless of location.
- Why? It reveals how different skills impact 
salary levels for Data Analysts and helps identify 
the most financially rewarding skills to acquire or improve. */

SELECT
    skills,
    ROUND(AVG(job_postings_fact.salary_year_avg),0) AS average_salary
FROM job_postings_fact
INNER JOIN 
    skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN 
    skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg IS NOT NULL
GROUP BY
    skills
ORDER BY
    average_salary DESC
LIMIT 25

/* Quick insights 
- SVN is probably an outlier. Its 400,000 average is more than double the next skill, Solidity at 179,000. 
Without SVN, the range is about 115,000 to 179,000.
- DevOps and infrastructure skills make up the largest group. 
Terraform, VMware, Puppet, Ansible, GitLab, Bitbucket and Atlassian 
suggest that analysts who can manage deployment and infrastructure 
are paid well.
- Machine learning and artificial intelligence (AI) skills 
are well represented. DataRobot, MXNet, Keras, PyTorch, Hugging Face 
and TensorFlow point to a premium for analysts who move into modelling.
- Data engineering tools add a pay boost. Kafka, Airflow, Cassandra, 
Couchbase and Scala relate to building and running data pipelines, 
not just analysing the results.
- Version control comes up repeatedly. SVN, GitLab and Bitbucket 
are all on the list.*/

