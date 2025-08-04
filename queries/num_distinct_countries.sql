-- num_distinct_countries 
SELECT COUNT(DISTINCT public.international_debt.country_name) AS total_distinct_countries
FROM public.international_debt