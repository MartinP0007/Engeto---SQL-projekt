/*
* OTÁZKA č. 2	-- KOLIK JE MOŽNÉ SI KOPIT LITRŮ MLÉKA A KILOGRAMŮ CHLEBA ZA PRVNÍ A POSLEDNÍ SROVNATELNÉ OBDOBÍ V DOSTUPNÝCH DATECH CEN A MEZD
*/

WITH vybrane_produkty AS (
    SELECT *
    FROM t_martin_pokorny_project_sql_primary_final tmp
    	WHERE category_code IN ('114201', '111301')
),
spolecne_datum AS (
    SELECT
        a.category_code,
        a.comodity_name,
        a.comodity_price ,
        a.price_unit,
        a.payroll_year,
        a.payroll_quarter,
        ROUND(AVG(a.payroll_average)::numeric, 2) AS payroll_average2
    FROM vybrane_produkty a
    JOIN vybrane_produkty b
        ON a.payroll_year  = b.payroll_year
        AND a.payroll_quarter = b.payroll_quarter
        AND a.category_code <> b.category_code
    WHERE a.comodity_price  IS NOT NULL
      AND b.comodity_price  IS NOT NULL
    GROUP BY
    	a.category_code,
    	a.comodity_name,
    	a.comodity_price,
    	a.price_unit,
    	a.payroll_year,
    	a.payroll_quarter
),
prvni_posledni AS (
    -- první období
    SELECT DISTINCT ON (category_code)
        category_code,
        comodity_name,
        comodity_price,
        payroll_year AS prvni_date_year,
        payroll_quarter AS prvni_date_quarter,
        payroll_average2,
        price_unit
    FROM spolecne_datum
    ORDER BY 
    	category_code, 
    	payroll_year, 
    	payroll_quarter
),
posledni AS (
    -- poslední období
    SELECT DISTINCT ON (category_code)
        category_code,
        comodity_name,
        comodity_price,
        payroll_year AS poslední_date_year,
        payroll_quarter AS poslední_date_quarter,
        payroll_average2,
        price_unit
    FROM spolecne_datum
    ORDER BY category_code, payroll_year DESC, payroll_quarter DESC
)
SELECT 
    category_code,
    comodity_name,
	--'prvni' AS typ_obdobi,
   	prvni_date_year AS date_year,
    prvni_date_quarter AS date_quarter,
    comodity_price,
    payroll_average2,
    round(payroll_average2/comodity_price, 2) AS pocet_zbozi,
    price_unit
FROM prvni_posledni
UNION ALL
SELECT
    category_code,
    comodity_name,
	--'posledni' AS typ_obdobi,
    poslední_date_year AS date_year,
    poslední_date_quarter AS date_quarter,
    comodity_price,
    payroll_average2,
    round(payroll_average2/comodity_price, 2) AS pocet_zbozi,
    price_unit
FROM posledni
ORDER BY 
	category_code,
	--typ_obdobi desc
	date_year
	;