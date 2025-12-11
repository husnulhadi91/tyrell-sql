-- optimized-query.sql
SELECT 
    J.id,
    J.name,
    J.job_category_id,
    JC.name AS job_category_name,
    J.job_type_id,
    JT.name AS job_type_name,
    J.description,
    J.detail,
    J.business_skill,
    J.knowledge,
    J.location,
    J.activity,
    J.salary_statistic_group,
    J.salary_range_first_year,
    J.salary_range_average,
    J.salary_range_remarks,
    J.restriction,
    J.remarks,
    J.sort_order,
    J.publish_status,
    GROUP_CONCAT(DISTINCT P.name ORDER BY P.name ASC) AS personalities,
    GROUP_CONCAT(DISTINCT PS.name ORDER BY PS.name ASC) AS practical_skills,
    GROUP_CONCAT(DISTINCT BA.name ORDER BY BA.name ASC) AS basic_abilities,
    GROUP_CONCAT(DISTINCT T.name ORDER BY T.name ASC) AS tools,
    GROUP_CONCAT(DISTINCT CP.name ORDER BY CP.name ASC) AS career_paths,
    GROUP_CONCAT(DISTINCT RQ.name ORDER BY RQ.name ASC) AS recommended_qualifications,
    GROUP_CONCAT(DISTINCT REQ.name ORDER BY REQ.name ASC) AS required_qualifications
FROM (
    SELECT id
    FROM jobs
    WHERE publish_status = 1
      AND deleted IS NULL
      AND MATCH (
          name, description, detail, business_skill, knowledge,
          location, activity, salary_statistic_group, salary_range_remarks,
          restriction, remarks
      ) AGAINST ('キャビンアテンダント' IN BOOLEAN MODE)
    ORDER BY sort_order DESC, id DESC
    LIMIT 50 OFFSET 0
) AS F
JOIN jobs J ON J.id = F.id
JOIN job_categories JC ON JC.id = J.job_category_id AND JC.deleted IS NULL
JOIN job_types JT ON JT.id = J.job_type_id AND JT.deleted IS NULL
LEFT JOIN jobs_personalities JP ON JP.job_id = J.id
LEFT JOIN personalities P ON P.id = JP.personality_id AND P.deleted IS NULL
LEFT JOIN jobs_practical_skills JPS ON JPS.job_id = J.id
LEFT JOIN practical_skills PS ON PS.id = JPS.practical_skill_id AND PS.deleted IS NULL
LEFT JOIN jobs_basic_abilities JBA ON JBA.job_id = J.id
LEFT JOIN basic_abilities BA ON BA.id = JBA.basic_ability_id AND BA.deleted IS NULL
LEFT JOIN jobs_tools JT2 ON JT2.job_id = J.id
LEFT JOIN affiliates T ON T.id = JT2.affiliate_id AND T.type = 1 AND T.deleted IS NULL
LEFT JOIN jobs_career_paths JCP ON JCP.job_id = J.id
LEFT JOIN affiliates CP ON CP.id = JCP.affiliate_id AND CP.type = 3 AND CP.deleted IS NULL
LEFT JOIN jobs_rec_qualifications JRQ ON JRQ.job_id = J.id
LEFT JOIN affiliates RQ ON RQ.id = JRQ.affiliate_id AND RQ.type = 2 AND RQ.deleted IS NULL
LEFT JOIN jobs_req_qualifications JREQ ON JREQ.job_id = J.id
LEFT JOIN affiliates REQ ON REQ.id = JREQ.affiliate_id AND REQ.type = 2 AND REQ.deleted IS NULL
GROUP BY J.id
ORDER BY J.sort_order DESC, J.id DESC;

