-- highest_debt_country 
SELECT public.international_debt.country_name, SUM(debt) AS total_debt
FROM public.international_debt
GROUP BY public.international_debt.country_name
ORDER BY total_debt DESC
LIMIT 1;