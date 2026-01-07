/*
    Question: What are the top skills based on salary.
    - look  at the average salary associated with each skills for Data Analyst position
    - Focuses on roles with specified salaries, regardless of location
    - Why? It reveales how differnt skills imppact salary levels for Data Analysts and help identify the most financilally rewarding skills to acquire or improve
*/


SELECT 
    skills,
    ROUND(AVG(salary_year_avg),2) AS Average_Salary
FROM job_postings_fact
INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' 
    AND 
    salary_year_avg IS NOT NULL
    AND
    job_work_from_home = TRUE
GROUP BY
    skills
ORDER BY
    Average_Salary DESC
Limit 25