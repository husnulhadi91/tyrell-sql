-- indexing.sql
ALTER TABLE jobs ADD FULLTEXT ft_jobs (
    name, description, detail, business_skill, knowledge,
    location, activity, salary_statistic_group, salary_range_remarks,
    restriction, remarks
);
ALTER TABLE personalities ADD FULLTEXT ft_personalities (name);
ALTER TABLE practical_skills ADD FULLTEXT ft_practical (name);
ALTER TABLE basic_abilities ADD FULLTEXT ft_basic (name);
ALTER TABLE affiliates ADD FULLTEXT ft_affiliates (name);
