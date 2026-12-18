SELECT
      borough AS DISTRITO,
      minor_category AS CRIMEN,
      SUM(value) AS TOTAL_CRIMENES

FROM `bigquery-public-data.london_crime.crime_by_lsoa`

GROUP BY DISTRITO, CRIMEN

QUALIFY ROW_NUMBER() OVER (
  PARTITION BY borough 
  ORDER BY SUM(value) DESC
) <= 5

ORDER BY DISTRITO, TOTAL_CRIMENES DESC
