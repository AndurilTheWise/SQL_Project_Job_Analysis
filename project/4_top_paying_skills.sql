/*
 What are the top skills based on salary?
 - Look at the average salary associated with each skill for Cloud Engineer positions
 - Focus on roles with specified salaries, regardless of location
 - Why? It reveals how different skills impact salary levels for Cloud Engineers and
 helps identify the most financially rewarding skills to acquire or improve
 */
SELECT skills,
    ROUND(AVG(salary_year_avg), 2) AS average_salary
FROM job_postings_fact
    INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
WHERE job_title_short = 'Cloud Engineer'
    AND salary_year_avg IS NOT NULL
    AND job_work_from_home = TRUE
GROUP BY skills
ORDER BY average_salary DESC
LIMIT 25
    /*
     Here is a breakdown of the results for top paying skills for cloud engineers
     - Core Engineering Outperforms Scripting: The highest salaries go to those who build complex applications
     - The Orchestration Premium: Managing scale is worth far more than just containerization.
     Kubernetes experts earn more than engineers with just Docker skills.
     - Scarcity Beats Popularity: "Standard" skills like AWS and data analytics tools (SQL, Tableau) 
     sit at the bottom of the list (~$110k) likely due to high talent supply,
     while enterprise-focused skills like Azure ($146k) and Linux command a premium due to scarcity.
     
     [
     {
     "skills": "mongodb",
     "average_salary": "194666.67"
     },
     {
     "skills": "java",
     "average_salary": "193250.00"
     },
     {
     "skills": "javascript",
     "average_salary": "182500.00"
     },
     {
     "skills": "splunk",
     "average_salary": "182500.00"
     },
     {
     "skills": "kubernetes",
     "average_salary": "182500.00"
     },
     {
     "skills": "c++",
     "average_salary": "180500.00"
     },
     {
     "skills": "swift",
     "average_salary": "180000.00"
     },
     {
     "skills": "go",
     "average_salary": "168833.33"
     },
     {
     "skills": "linux",
     "average_salary": "161250.00"
     },
     {
     "skills": "azure",
     "average_salary": "146250.00"
     },
     {
     "skills": "python",
     "average_salary": "139300.00"
     },
     {
     "skills": "gcp",
     "average_salary": "137500.00"
     },
     {
     "skills": "kafka",
     "average_salary": "120000.00"
     },
     {
     "skills": "elasticsearch",
     "average_salary": "120000.00"
     },
     {
     "skills": "spark",
     "average_salary": "120000.00"
     },
     {
     "skills": "pyspark",
     "average_salary": "120000.00"
     },
     {
     "skills": "sql",
     "average_salary": "115000.00"
     },
     {
     "skills": "airflow",
     "average_salary": "110000.00"
     },
     {
     "skills": "bigquery",
     "average_salary": "110000.00"
     },
     {
     "skills": "looker",
     "average_salary": "110000.00"
     },
     {
     "skills": "redshift",
     "average_salary": "110000.00"
     },
     {
     "skills": "snowflake",
     "average_salary": "110000.00"
     },
     {
     "skills": "tableau",
     "average_salary": "110000.00"
     },
     {
     "skills": "aws",
     "average_salary": "106666.67"
     },
     {
     "skills": "docker",
     "average_salary": "105000.00"
     }
     ]