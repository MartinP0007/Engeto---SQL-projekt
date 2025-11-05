/*
* OTÁZKA č. 1	-- ROSTOU V PRŮBĚHU LET MZDY VE VŠECH ODVĚTVÍCH NEBO V NĚKTERÝCH KLESAJÍ?
*/

SELECT 
	tmp.industry_branch_code ,
	tmp.industry_name ,
	tmp.payroll_year ,
	tmp.payroll_average
FROM t_martin_pokorny_project_sql_primary_final tmp
GROUP BY
	tmp.payroll_year,
	tmp.industry_branch_code,
	tmp.industry_name,
	tmp.payroll_average
ORDER BY 
	tmp.industry_branch_code ASC,
	tmp.payroll_year ASC  ;