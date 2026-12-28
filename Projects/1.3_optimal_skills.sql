/*
Question: What are the most optimal skills for data engineers—balancing both demand and salary?
- Create a ranking column that combines demand count and median salary to identify the most valuable skills.
- Focus only on remote Data Engineer positions with specified annual salaries.
- Why?
    - This approach highlights skills that balance market demand and financial reward. It weights core skills appropriately instead of letting rare, outlier skills distort the results.
    - The natural log transformation ensures that both high-salary and widely in-demand skills surface as the most practical and valuable to learn for data engineering careers.
*/


select sd.skills, 
round(median(jpf.salary_year_avg),0) as median_salary, 
-- count(jpf.*) as demand_count,
round(log(count(jpf.*)),1) as ln_demand_count,
round((median(jpf.salary_year_avg) * ln(count(jpf.*)))/1_000_000,2) as optimal_score

from job_postings_fact as jpf 

inner join skills_job_dim as sjd 
    On jpf.job_id = sjd.job_id
inner join skills_dim as sd 
    On sjd.skill_id = sd.skill_id

where jpf.job_title_short = 'Data Engineer' 
and jpf.job_work_from_home = True
and jpf.salary_year_avg is not null

Group by sd.skills
having count(jpf.*) > 100
order by optimal_score desc
Limit 25;

/*
┌────────────┬───────────────┬─────────────────┬───────────────┐
│   skills   │ median_salary │ ln_demand_count │ optimal_score │
│  varchar   │    double     │     double      │    double     │
├────────────┼───────────────┼─────────────────┼───────────────┤
│ terraform  │      184000.0 │             2.3 │          0.97 │
│ python     │      135000.0 │             3.1 │          0.95 │
│ sql        │      130000.0 │             3.1 │          0.91 │
│ aws        │      137320.0 │             2.9 │          0.91 │
│ airflow    │      150000.0 │             2.6 │          0.89 │
│ spark      │      140000.0 │             2.7 │          0.87 │
│ kafka      │      145000.0 │             2.5 │          0.82 │
│ snowflake  │      135500.0 │             2.6 │          0.82 │
│ azure      │      128000.0 │             2.7 │          0.79 │
│ java       │      135000.0 │             2.5 │          0.77 │
│ scala      │      137290.0 │             2.4 │          0.76 │
│ kubernetes │      150500.0 │             2.2 │          0.75 │
│ git        │      140000.0 │             2.3 │          0.75 │
│ databricks │      132750.0 │             2.4 │          0.74 │
│ redshift   │      130000.0 │             2.4 │          0.73 │
│ gcp        │      136000.0 │             2.3 │          0.72 │
│ hadoop     │      135000.0 │             2.3 │          0.71 │
│ nosql      │      134415.0 │             2.3 │          0.71 │
│ pyspark    │      140000.0 │             2.2 │           0.7 │
│ mongodb    │      135750.0 │             2.1 │          0.67 │
│ docker     │      135000.0 │             2.2 │          0.67 │
│ r          │      134775.0 │             2.1 │          0.66 │
│ go         │      140000.0 │             2.1 │          0.66 │
│ bigquery   │      135000.0 │             2.1 │          0.65 │
│ github     │      135000.0 │             2.1 │          0.65 │
└────────────┴───────────────┴─────────────────┴───────────────┘
*/
