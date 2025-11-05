/*
* SEDONDARY TABLE
*/

DROP TABLE IF EXISTS t_martin_pokorny_SQL_secondary_final;


CREATE TABLE t_martin_pokorny_SQL_secondary_final AS;
-- VÝSLEDNÁ TABULKA ZOBRAZUJE JEN CZECH REPUBLIC
WITH avg_payroll AS (
	SELECT
		cp.payroll_year ,
		avg(cp.value) AS avg_payroll,
		'Czech Republic' AS country
	FROM czechia_payroll cp 
	WHERE 
		cp.value_type_code = 5958
		AND cp.unit_code = 200
		AND cp.calculation_code = 200
	GROUP BY
		cp.payroll_year
), 
avg_price AS (
	SELECT 
		EXTRACT(YEAR FROM date_from) AS price_year,
    	'Czech Republic' AS country,
    	avg(value) AS avg_price
	FROM czechia_price cp
	GROUP BY
		price_year
)
SELECT
	e.year ,
	e.country ,
	avpay.avg_payroll,
	avpri.avg_price,
	e.gdp 
FROM avg_payroll avpay
JOIN economies e
	ON avpay.payroll_year = e.YEAR
	AND avpay.country = e.country 
JOIN avg_price avpri
	ON e.year = avpri.price_year
	AND e.country = avpri.country
ORDER BY 
	e."year" 
;







-- VÝSLEDNÁ TABULKA ZOBRAZÍ VŠECHNY ZEMĚ Z TABULKY ECONOMIES
WITH avg_payroll AS (
    SELECT
        payroll_year,
        AVG(value) AS avg_payroll
    FROM czechia_payroll
    WHERE 
        value_type_code = 5958
        AND unit_code = 200
        AND calculation_code = 200
    GROUP BY
        payroll_year
), 
avg_price AS (
    SELECT
        EXTRACT(YEAR FROM date_from) AS price_year,
        AVG(value) AS avg_price
    FROM czechia_price
    GROUP BY
        price_year
)
SELECT
    e.year,
    e.country,
    avpay.avg_payroll,
    avpri.avg_price,
    e.gdp
FROM economies e
LEFT JOIN avg_payroll avpay
    ON e.year = avpay.payroll_year
    AND e.country = 'Czech Republic'
LEFT JOIN avg_price avpri
    ON e.year = avpri.price_year
    AND e.country = 'Czech Republic'
ORDER BY
    e.country,
    e.year;

	
	
