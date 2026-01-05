select 
    skills,
    round(avg(salary_year_avg),0) as avg_salary
FROM
    job_postings_fact
LEFT JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
LEFT JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
WHERE
    job_title_short = 'Data Analyst' AND
    salary_year_avg is NOT NULL
GROUP BY 
    skills
ORDER BY
    avg_salary DESC
LIMIT
    25;