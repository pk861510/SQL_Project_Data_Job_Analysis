WITH skill_demand AS (
    SELECT 
        skills_dim.skill_id,
        skills_dim.skills,
        count(skills_dim.skills) as skills_count
    FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        job_work_from_home = TRUE AND
        salary_year_avg is NOT NULL

    GROUP BY
        skills_dim.skill_id

),
average_salary as (
    select 
        skills_job_dim.skill_id,
        round(avg(salary_year_avg),0) as avg_salary
    FROM
        job_postings_fact
    INNER JOIN skills_job_dim ON skills_job_dim.job_id = job_postings_fact.job_id
    INNER JOIN skills_dim ON skills_dim.skill_id = skills_job_dim.skill_id
    WHERE
        job_title_short = 'Data Analyst' AND
        salary_year_avg is NOT NULL AND
        job_work_from_home = TRUE
    GROUP BY 
        skills_job_dim.skill_id

)
SELECT
    skill_demand.skill_id,
    skill_demand.skills,
    skill_demand.skills_count,
    average_salary.avg_salary
FROM 
    skill_demand
INNER JOIN 
    average_salary 
    ON skill_demand.skill_id = average_salary.skill_id
ORDER BY 
    skills_count DESC,
    avg_salary DESC
LIMIT 25;