-- lowest_principal_repayment 
SELECT public.international_debt.country_name, public.international_debt.indicator_name, MIN(debt) AS lowest_repayment
FROM public.international_debt
WHERE public.international_debt.indicator_code = 'DT.AMT.DLXF.CD'
GROUP BY public.international_debt.country_name, public.international_debt.indicator_name
ORDER BY lowest_repayment
LIMIT 1;