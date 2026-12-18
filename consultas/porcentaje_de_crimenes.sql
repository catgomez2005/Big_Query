SELECT 
      major_category as TIPO_CRIMEN, 
      minor_category as CRIMEN,
      ROUND((SUM(value)/
      (     SELECT 
                  SUM(value)
            FROM `bigquery-public-data.london_crime.crime_by_lsoa` 
            WHERE major_category = C.major_category
      ) * 100), 4) as PORCENTAJE
FROM `bigquery-public-data.london_crime.crime_by_lsoa` C

GROUP BY major_category, minor_category

ORDER BY TIPO_CRIMEN DESC
