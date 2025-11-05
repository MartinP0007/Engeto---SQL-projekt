
/*
* PRIMÁRNÍ TABULKA
*/
DROP TABLE IF EXISTS t_martin_pokorny_project_SQL_primary_final;


CREATE TABLE t_martin_pokorny_project_SQL_primary_final;
SELECT
    cp.industry_branch_code, 
    cpib.name AS industry_name,
    cp.payroll_year,
    cp.payroll_quarter,
    ROUND(AVG(cp.value)::numeric, 2) AS payroll_average,
    cpc.cpr_category_code AS category_code,
    cpc.comodity_name,
    cpc.price_value,
    cpc.price_unit,
    cpc.comodity_price
FROM czechia_payroll cp 
JOIN czechia_payroll_industry_branch cpib 
    ON cp.industry_branch_code = cpib.code
LEFT JOIN (
    SELECT 
        category_code AS cpr_category_code,
        cpc.name AS comodity_name,
        cpc.price_value,
        cpc.price_unit,
        ROUND(AVG(value)::numeric, 2) AS comodity_price,
        EXTRACT(YEAR FROM date_from) AS price_year,
        EXTRACT (quarter FROM date_to) AS price_quarter
    FROM czechia_price cp
    JOIN czechia_price_category cpc 
        ON cp.category_code = cpc.code
    WHERE region_code IS NULL
    GROUP BY 
        category_code,
        EXTRACT(YEAR FROM date_from),
        EXTRACT (quarter FROM date_to),
        cpc.name,
        cpc.price_value,
        cpc.price_unit
) cpc
    ON cp.payroll_year = cpc.price_year
     AND cp.payroll_quarter = cpc.price_quarter
WHERE cp.value_type_code = 5958
	AND cp.unit_code = 200
	AND cp.calculation_code = 200
GROUP BY 
    cp.industry_branch_code,
    cpib.name,
    cp.payroll_year,
    cp.payroll_quarter,
    cpc.cpr_category_code,
    cpc.comodity_name,
    cpc.price_value,
    cpc.price_unit,
    cpc.comodity_price
ORDER BY
    cp.industry_branch_code,
    cp.payroll_year,
	cpc.cpr_category_code;



	