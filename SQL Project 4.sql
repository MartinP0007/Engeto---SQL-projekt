/*
* OTÁZKA č. 4	-- EXISTUJE ROK, VE KTERÉM BYL MEZIROČNÍ NÁRŮST CEN PROTRAVIN VÝRAZNĚ VYŠŠÍ NEŽ RŮST MEZD (VĚTŠÍ NEŽ 10%)?
*/

WITH yearly_data AS (
    SELECT 
        tmp.payroll_year AS year,
        --tmp.category_code,
        round(AVG(tmp.payroll_average),2) AS payroll_avg,
        round(AVG(tmp.comodity_price),2) AS price_avg
    FROM t_martin_pokorny_project_sql_primary_final tmp
    GROUP BY
        tmp.payroll_year
        --tmp.category_code
	ORDER BY 
		year
)
SELECT 
    year,
    --category_code,
    payroll_avg,
    price_avg,
    round((payroll_avg - LAG(payroll_avg) OVER (ORDER BY year))/LAG(payroll_avg) OVER (ORDER BY year)*100,2) AS payroll_change,
    round((price_avg - LAG(price_avg) OVER (ORDER BY year))/LAG(price_avg) OVER (ORDER BY year)*100,2) AS price_change
FROM yearly_data
ORDER BY 
    --category_code,
    year;
    


