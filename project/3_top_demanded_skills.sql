/*
 What are the most in demand skills for Cloud Engineers?
 - Join job postings to inner join table similar to query2
 - Identify the top 5 in demand skills for a cloud engineer.
 - Focus on all job postings.
 - Why? Retrieves the top 5 skills with the highest demand in the job market,
 providing insights into the most valuable skills for job seekers.
 */
SELECT skills,
    COUNT(skills_job_dim.job_id) AS demand_count
FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Cloud Engineer'
    AND job_work_from_home = TRUE
GROUP BY skills
ORDER BY demand_count DESC
LIMIT 5
    /*
     Here is the breakdown of the most demanded skills for a Cloud Engineer in 2023.
     Proficiency in core cloud platforms like AWS and Azure remains fundamental, emphasizing the need for a strong foundation in DevOps principles and container orchestration. 
     Kubernetes is essential for managing containerized workloads, while automation and infrastructure-as-code are driven by strong scripting and programming skills,
     particularly Python. Furthermore, SQL skills are crucial for managing and maintaining the relational and non-relational database services offered by the major cloud providers.
     [
     {
     "skills": "python",
     "demand_count": "203"
     },
     {
     "skills": "aws",
     "demand_count": "190"
     },
     {
     "skills": "sql",
     "demand_count": "163"
     },
     {
     "skills": "azure",
     "demand_count": "130"
     },
     {
     "skills": "kubernetes",
     "demand_count": "94"
     }
     ]
     */