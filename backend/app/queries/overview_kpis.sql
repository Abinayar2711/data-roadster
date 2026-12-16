SELECT
    COUNT(DISTINCT global_event_id) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('900', '903', '925')
    ) AS ip_general_courses,
    COALESCE(SUM(total_registered_participants) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('900', '903', '925')
    ), 0) AS ip_general_participants,
    COUNT(DISTINCT global_event_id) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('913', '914')
    ) AS ip_vacation_courses,
    COALESCE(SUM(total_registered_participants) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('913', '914')
    ), 0) AS ip_vacation_participants,
    COUNT(DISTINCT global_event_id) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('900', '903', '913', '914', '925')
    ) AS ip_combined_courses,
    COALESCE(SUM(total_registered_participants) FILTER (
        WHERE desk_id = 1 AND course_type_code::text IN ('900', '903', '913', '914', '925')
    ), 0) AS ip_combined_participants,
    COUNT(DISTINCT global_event_id) FILTER (
        WHERE desk_id = 22
    ) AS hp_courses,
    COALESCE(SUM(total_registered_participants) FILTER (
        WHERE desk_id = 22
    ), 0) AS hp_participants
FROM v_llm_secure_event_summary
WHERE COALESCE(event_status, 'Not Cancelled') != 'Cancelled'
  AND event_start_date >= (CURRENT_DATE - INTERVAL '3 months')
