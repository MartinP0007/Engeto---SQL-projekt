/*
* OTÁZKA č. 5	-- MÁ VÝŠKA HDP VLIV NA ZMĚNY VE MZDÁCH A CENÁCH POTRAVIN?
* 				-- neboli, pokud HDP vzroste výrazněji v jednom roce, projeví se to na cenách potravin či mzdách ve stejném nebo následujícím roce výraznějším růstem?
*/

SELECT
	*,
	round(((gdp - LAG (gdp) OVER (ORDER BY tmps."year" ))/NULLIF (LAG (gdp) OVER (ORDER BY tmps."year" ), 0)*100)::numeric, 2) AS gdp_diff_percent,
	round(((avg_payroll - LAG (avg_payroll) OVER (ORDER BY tmps."year" ))/LAG (avg_payroll) OVER (ORDER BY tmps."year" )*100)::numeric, 2) AS payroll_diff_percent,
	round(((avg_price - LAG (avg_price) OVER (ORDER BY tmps."year" ))/NULLIF (LAG (avg_price) OVER (ORDER BY tmps."year" ), 0)*100)::numeric, 2) AS price_diff_percent
FROM t_martin_pokorny_sql_secondary_final tmps
ORDER BY 
	tmps."year" 
;
