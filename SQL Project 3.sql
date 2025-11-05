/*
* OTÁZKA č. 3	-- KTERÁ KATEGORIE POTRAVIN ZDRAŽUJE NEJPOMALEJI (JE U NÍ NEJNIŽŠÍ PROCENTUÁLNÍ MEZIROČNÍ NÁRŮST)?
*/

WITH base AS (
	SELECT
		tmp.category_code,
		tmp.comodity_name,
		tmp.payroll_year,
		AVG(tmp.comodity_price) AS avg_price,
		LAG(AVG(tmp.comodity_price)) OVER (PARTITION BY category_code ORDER BY payroll_year
		) AS previous_year_price
	FROM t_martin_pokorny_project_sql_primary_final tmp
	WHERE tmp.category_code IS NOT NULL 
	GROUP BY tmp.category_code, tmp.comodity_name, tmp.payroll_year
),
calc AS (
	SELECT
		category_code,
		comodity_name,
		payroll_year,
		ROUND(((avg_price - previous_year_price)/previous_year_price * 100)::NUMERIC, 2) AS diff_percent
	FROM base
)
SELECT 
	calc.category_code ,
	calc.comodity_name ,
	ROUND(AVG(diff_percent), 2) AS avg_diff_percent
FROM calc
GROUP BY 
	calc.category_code ,
	calc.comodity_name 
ORDER BY
	avg_diff_percent
LIMIT 1;
