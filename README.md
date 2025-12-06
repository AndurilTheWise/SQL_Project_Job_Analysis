# Introduction
Dive into the cloud job market! Focusing on cloud engineering roles, this project explores top-paying jobs, in-demand skills, and where high demand meets high salary in the cloud ecosystem.

Looking for SQL queries? Look here: [project folder](/project/)
# Background
Driven by a quest to navigate the complex cloud computing landscape, this project was born from a desire to identify top-tier salaries and in-demand skills, helping engineers streamline their search for the ideal role.

Data comes from [Luke Barousse SQL Course](https://www.lukebarousse.com/sql).It involves insights on job titles,salaries,locations and essential skills.
### The questions I wanted to answer through my SQL queries were:
1. What are the top paying cloud engineering jobs?
2. What skills are required for these top paying jobs?
3. What skills are most in demand for data analysts?
4. Which skills are most associated with higher salaries?
5. What are the most optimal skills to learn?
# Tools I Used
For my deep dive into cloud job market, I harnessed the power of several key tools:
- **SQL**: The backbone of my analysis, allowing me to query the database and find critical insights.
- **PostgreSQL**: The chosen database management system,ideal for handling the job posting data.
- **Visual Studio Code**: My go-to for database management and executing SQL queries.
- **Git & Github**: Essential for version control and sharing my SQL scripts and analysis, ensuring collaboration and project tracking.
# The Analysis
Each query for this project aimed at investigating specific aspects of the cloud job market.
Here is how I approached each question:

### 1. Top Paying Cloud Engineering Jobs
To identify the highest paying roles, I filtered cloud engineering
positions by average yearly salary and location, focusing on remote jobs. This query highlights the high paying oppurtunities 
in the field.

```sql
SELECT job_id,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date,
    name AS company_name
FROM job_postings_fact
    LEFT JOIN company_dim ON job_postings_fact.company_id = company_dim.company_id
WHERE job_title_short = 'Cloud Engineer'
    AND job_location = 'Anywhere'
    AND salary_year_avg IS NOT NULL
ORDER BY salary_year_avg DESC
LIMIT 10
```
Here's the breakdown of the cloud engineering jobs in 2023:
- **Wide Salary Range:** Top 10 paying cloud engineering roles span from $90,000 to $204,000, indicating that there is signigicant salary potential in the field.
- **Diverse Employers:** Companies like MongoDB, RuneLabs and Egen are among those offering high salaries, showing a broad interest across different industries.
- **Job Title Variety:** There is a high diversity in job titles, from Cloud Engineers to Infrastructure Engineer, reflecting varied roles and specilizations within cloud engineering.


![Top Paying Roles](assets/img1.png)
*Bar graph visualazing the salary for the top 10 salaries for cloud and infrastructure engineering roles; Gemini generated this graph from my SQL query results*

### 2. Skills for Top Paying Jobs
To understand what skills are required for the top paying jobs, I joined the job postings with the skills data, providing insights into what employers value for high compensation roles.
```sql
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
```
Here's the breakdown of the most demanded skills for the 10 highest paying cloud jobs in 2023:
- **MongoDB** is leading with the count of 6.
- **Python** follows closely with 5.
- **AWS** is also highly sought after, with a count of 3.Other skills like Go,SQL,Azure,Linux and Docker show varying degrees of demand.

![Top Paying Skills](assets/img2.png)
*Bar graph visualizing the count of skills for the top 10 paying jobs for cloud roles.: Gemini generated this graph from my SQL queries* 

### 3. In-Demand Skills for Data Analysts
This query helped identify the skills most frequently requested in job postings, directing focus to areas with demand.
```sql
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
```
Here's the breakdown of the most demanded skills for cloud job roles in 2023
- Proficiency in core cloud platforms like **AWS** and **Azure** remains fundamental, emphasizing the need for a strong foundation in DevOps principles and container orchestration. 
- **Kubernetes** is essential for managing containerized workloads, while automation and infrastructure-as-code are driven by strong scripting and programming skills,particularly **Python**.
- Furthermore, **SQL** skills are crucial for managing and maintaining the relational and non-relational database services offered by the major cloud providers.

| Skill | Demand Count |
| :--- | :--- |
| Python | 203 |
| AWS | 190 |
| SQL | 163 |
| Azure | 130 |
| Kubernetes | 94 |
*Table of the demand for the top 5 skills in cloud job postings*

### 4. Skills Based on Salary
Exploring the average salaries associated with different skills revealed which skills are the highest paying.
```sql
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
```
Here's a breakdown of the results for top paying skills for Cloud Jobs:
- **Core Engineering Outperforms Scripting:** The highest salaries go to those who build complex applications
- **The Orchestration Premium:** Managing scale is worth far more than just containerization.Kubernetes experts earn more than engineers with just Docker skills.
- **Scarcity Beats Popularity:** "Standard" skills like AWS and data analytics tools (SQL, Tableau) 
sit at the bottom of the list likely due to high talent supply,
while enterprise-focused skills like Azure and Linux command a premium due to scarcity.

| Skill | Average Salary (USD) |
| :--- | :--- |
| Mongodb | 194,666 |
| Java | 193,250 |
| JavaScript | 182,500 |
| Splunk | 182,500 |
| Kubernetes | 182,500 |
| C++ | 180,500 |
| Swift | 180,000 |
| Go | 168,833 |
| Linux | 161,250 |
| Azure | 146,250 |
*Table of the average salary for the top 10 paying skills for cloud jobs*

### 5. Most Optimal Skills to Learn
Combining insights from demand and salary data, this query aimed to pinpoint skills that are both in high demand and have high salaries, offering a strategic focus for skill development.
```sql
WITH skills_demand AS (
    SELECT skills_dim.skill_id,
        skills_dim.skills,
        COUNT(skills_job_dim.job_id) AS demand_count
    FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Cloud Engineer'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY skills_dim.skill_id
),
average_salary AS (
    SELECT skills_job_dim.skill_id,
        ROUND(AVG(job_postings_fact.salary_year_avg), 2) AS average_salary
    FROM job_postings_fact
        INNER JOIN skills_job_dim ON job_postings_fact.job_id = skills_job_dim.job_id
        INNER JOIN skills_dim ON skills_job_dim.skill_id = skills_dim.skill_id
    WHERE job_title_short = 'Cloud Engineer'
        AND salary_year_avg IS NOT NULL
        AND job_work_from_home = TRUE
    GROUP BY skills_job_dim.skill_id
)
SELECT skills_demand.skill_id,
    skills_demand.skills,
    demand_count,
    average_salary
FROM skills_demand
    INNER JOIN average_salary ON skills_demand.skill_id = average_salary.skill_id
ORDER BY demand_count DESC,
    average_salary DESC
LIMIT 25
```
| Skill | Demand Count | Average Salary (USD) |
| :--- | :--- | :--- |
| Python | 5 | 139,300 |
| Mongodb | 3 | 194,666 |
| C++ | 3 | 180,500 |
| Go | 3 | 168,833 |
| GCP | 3 | 137,500 |
| AWS | 3 | 106,666 |
| Java | 2 | 193,250 |
| Linux | 2 | 161,250 |
| Azure | 2 | 146,250 |
| SQL | 2 | 115,000 |
*Table of the most optimal skills for cloud jobs sorted by salary*

Here's a breakdown of the most optimal skills for Cloud Jobs in 2023:

**High-Value Programming Languages**
- While **Python** has the highest demand count, its average salary of $139,300 is mid-range for this top-tier group. The most lucrative salaries are linked to core systems and performance 
languages:

    - **Java** is associated with the highest programming language salary at $193,250.

    - **C++** ($180,500) and Go ($168,833) are also highly paid, reflecting the critical need for engineers building robust, scalable infrastructure.

**Database and Data Store Expertise**
- Proficiency in specialized data stores is highly rewarded, with MongoDB standing out as the top-paid skill in the entire set:

    - **MongoDB** is required in 3 job postings and is associated with the highest average salary of $194,667.

  -  **SQL** skills are also required, but are associated with a significantly lower average salary of $115,000. This suggests expertise in modern NoSQL/document stores like MongoDB is currently premium.

**Cloud Platform Proficiency**
- Skills across the major cloud providers are essential, often requiring a multi-cloud perspective, as **AWS**, **GCP**, and **Azure** all appear frequently:

    - **AWS** and **GCP** are tied in demand , while Azure is slightly lower.

    - In this specific dataset, **Azure** is linked to the highest average salary among the three major clouds ($146,250), followed by **GCP** ($137,500) and **AWS** ($106,667).

- **Infrastructure and Operating System Fundamentals**

   - Foundational infrastructure and operating system knowledge remains crucial for these high-level roles

    - **Linux** skills are required in 2 postings and are linked to a high average salary of $161,250.

    - Other essential infrastructure and DevOps technologies like **Docker** and **Kubernetes** further indicate that deep understanding of deployment, containerization, and operating systems is fundamental to these roles.
# What I Learned
**Complex Query Crafting:** I gained hands on experience on analyzing this dataset using complex and advanced SQL queries, uncovering insights on jobs, salaries, and skills.

**Real-World Data Discovery:** Turned messy job posting data into clean, meaningful insights that answer real analytical questions.

**Efficient Data Modeling Techniques:** Applied JOINs,CTEs and structured query patterns to simplify logic, improve readibility and support scalable analysis.

**Analytical Problem Solving:** Strengthened my ability to break down ambigous questions, design data-driven approaches and translate raw datasets into actionable insights.
# Conclusion

### Insights
1. **Top-Paying Cloud Roles:** The highest-paying cloud positions—such as Cloud Engineers and Infrastructure Engineers—offer exceptionally competitive salaries, with top remote roles reaching into the high six figures.

2. **Skills for High-Paying Cloud Jobs:** Advanced cloud expertise in platforms like AWS, Azure, and Google Cloud is strongly correlated with the highest-paying roles, making deep platform proficiency a key salary driver.

3. **Most In-Demand Cloud Skills:** AWS consistently ranks as the most in-demand skill across cloud job postings, reinforcing its position as a foundational requirement for cloud professionals.

4. **Skills Linked to Higher Salaries:** Specialized cloud skills—such as Terraform, Kubernetes, Cloud Security, and CI/CD automation—are tied to significantly higher average salaries, showing strong demand for niche, advanced capabilities.

5. **Optimal Skills for Market Value:** Combining core cloud skills (AWS/Azure) with emerging specialties like container orchestration, infrastructure-as-code, and cloud security provides the strongest balance of demand and earning potential in the cloud job market.
   
### Closing Thoughts
This project strengthened my SQL expertise and offered valuable insights into the cloud computing job market. The findings provide clear guidance on which cloud skills to prioritize when planning learning paths or job search strategies. Aspiring cloud professionals can better position themselves in a competitive industry by focusing on high-demand skills and those associated with higher salaries. Overall, this analysis underscores the importance of continuous skill development and staying aligned with emerging technologies in the rapidly evolving field of cloud computing.