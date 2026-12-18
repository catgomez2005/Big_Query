SELECT 
      borough as DISTRITO, 
      SUM(value) as CANTIDAD_DE_CRIMENES
FROM `bigquery-public-data.london_crime.crime_by_lsoa` 

GROUP BY borough

ORDER BY CANTIDAD_DE_CRIMENES DESC
