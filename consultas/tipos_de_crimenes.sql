SELECT 
      major_category as TIPO_CRIMEN, 
      SUM(value) as CANTIDAD
FROM `bigquery-public-data.london_crime.crime_by_lsoa` 

GROUP BY major_category

ORDER BY CANTIDAD DESC
