SELECT 
      year as ANIO,
      SUM(value) as CANTIDAD_CRIMENES
FROM `bigquery-public-data.london_crime.crime_by_lsoa` 

GROUP BY year

ORDER BY CANTIDAD_CRIMENES DESC
