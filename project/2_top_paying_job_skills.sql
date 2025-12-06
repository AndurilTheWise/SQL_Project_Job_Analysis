/*
 What skills are required for the top paying cloud enginner jobs?
 - Use the top 10 highest paying Cloud Engineer jobs from first query
 - Add the specific skills required for these roles
 - Why? It provides a detailed look at which high paying jobs demand certain skills,
 helping job seekers understand which skills to develop align with top salaries.
 */
WITH top_paying_jobs AS (
    SELECT job_id,
        job_title,
        salary_year_avg,
        name AS company_name
    FROM job_postings_fact
        LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
    WHERE job_title_short = 'Cloud Engineer'
        AND job_location = 'Anywhere'
        AND salary_year_avg IS NOT NULL
    ORDER BY salary_year_avg DESC
    LIMIT 10
)
SELECT top_paying_jobs.*,
    skills
FROM top_paying_jobs
    INNER JOIN skills_job_dim ON top_paying_jobs.job_id = skills_job_dim.job_id
    INNER JOIN skills_dim On skills_job_dim.skill_id = skills_dim.skill_id
ORDER BY salary_year_avg DESC
    /*
     Here's the breakdown of the most demanded skills for cloud engineers in 2023, based on job postings:
     MongoDB is leading with the count of 6.
     Python follows closely with 5.
     AWS is also highly sought after, with a count of 3.
     Other skills like Go,SQL,Azure,Linux and Docker show varying degrees of demand.
     [
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "python"
     },
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "java"
     },
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "go"
     },
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "c++"
     },
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 26505,
     "job_title": "Lead Engineer, Test Infrastructure",
     "salary_year_avg": "204000.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 1743693,
     "job_title": "Staff Engineer, Service Architecture",
     "salary_year_avg": "197500.0",
     "company_name": "MongoDB",
     "skills": "c++"
     },
     {
     "job_id": 1743693,
     "job_title": "Staff Engineer, Service Architecture",
     "salary_year_avg": "197500.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 1743693,
     "job_title": "Staff Engineer, Service Architecture",
     "salary_year_avg": "197500.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "python"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "java"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "go"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "javascript"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "mongodb"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "azure"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "gcp"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "linux"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "splunk"
     },
     {
     "job_id": 221257,
     "job_title": "Cloud Operations Engineer (3rd Shift, FedRamp)",
     "salary_year_avg": "182500.0",
     "company_name": "MongoDB",
     "skills": "kubernetes"
     },
     {
     "job_id": 1380951,
     "job_title": "Senior Mobile Engineer",
     "salary_year_avg": "180000.0",
     "company_name": "Rune Labs",
     "skills": "swift"
     },
     {
     "job_id": 451674,
     "job_title": "Server Engineer",
     "salary_year_avg": "140000.0",
     "company_name": "Ascendion",
     "skills": "c++"
     },
     {
     "job_id": 451674,
     "job_title": "Server Engineer",
     "salary_year_avg": "140000.0",
     "company_name": "Ascendion",
     "skills": "linux"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "sql"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "python"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "go"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "elasticsearch"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "aws"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "gcp"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "spark"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "pyspark"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "kafka"
     },
     {
     "job_id": 815908,
     "job_title": "Senior Infrastructure Engineer",
     "salary_year_avg": "120000.0",
     "company_name": "Egen",
     "skills": "docker"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "sql"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "azure"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "aws"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "bigquery"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "redshift"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "snowflake"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "gcp"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "airflow"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "tableau"
     },
     {
     "job_id": 526608,
     "job_title": "Customer Success Engineer",
     "salary_year_avg": "110000.0",
     "company_name": "Bigeye",
     "skills": "looker"
     },
     {
     "job_id": 425496,
     "job_title": "Customer Engineer, Computer Vision",
     "salary_year_avg": "100000.0",
     "company_name": "Scaleai",
     "skills": "python"
     },
     {
     "job_id": 425496,
     "job_title": "Customer Engineer, Computer Vision",
     "salary_year_avg": "100000.0",
     "company_name": "Scaleai",
     "skills": "typescript"
     },
     {
     "job_id": 1436913,
     "job_title": "Cloud Engineer",
     "salary_year_avg": "90000.0",
     "company_name": "Zyreoneconsulting LLC",
     "skills": "python"
     },
     {
     "job_id": 1436913,
     "job_title": "Cloud Engineer",
     "salary_year_avg": "90000.0",
     "company_name": "Zyreoneconsulting LLC",
     "skills": "aws"
     },
     {
     "job_id": 1436913,
     "job_title": "Cloud Engineer",
     "salary_year_avg": "90000.0",
     "company_name": "Zyreoneconsulting LLC",
     "skills": "docker"
     }
     ]
     */