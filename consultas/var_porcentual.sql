SELECT 
      borough as DISTRITO, 

      ROUND((((SUM( case when year=2016 then value else 0 end) - SUM( case when year=2011 then value else 0 end)) / 
      SUM( case when year=2011 then value else 0 end) ) * 100), 2 )  
      as VARIACION

FROM `bigquery-public-data.london_crime.crime_by_lsoa` 

GROUP BY borough

ORDER BY VARIACION DESC
