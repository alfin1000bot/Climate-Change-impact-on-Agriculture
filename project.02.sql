use ALFIN;
select * from CLIMATE_CHANGE;

#1 Top 5 countries having average soil health index
SELECT country,Crop_Type,AVG(Soil_Health_Index) as Avg_Soil_Health FROM climate_change GROUP BY country,Crop_Type
ORDER BY Avg_Soil_Health DESC LIMIT 5;

#2 Year wise trend in extreme weather events
SELECT Year,SUM(Extreme_Weather_Events) AS Total_Events FROM climate_change GROUP BY Year ORDER BY Year ;

#3 Countries that uses above average fertilizers and excluding non adaptive strategies
SELECT Country, Crop_Type, Fertilizer_Use_KG_per_HA, Adaptation_Strategies FROM climate_change WHERE
 Fertilizer_Use_KG_per_HA > 75 AND Adaptation_Strategies NOT IN ('No Adaptation');

#4 Countries where the crop yield is higher than Inida 
SELECT Country, Crop_Yield_MT_per_HA FROM climate_change WHERE Crop_Yield_MT_per_HA > ALL (SELECT Crop_Yield_MT_per_HA 
FROM climate_change WHERE Country = 'India');

#5 Crops where the region has both good soil and irrigation access
SELECT region,Crop_Type FROM climate_change WHERE Region IN (SELECT Region FROM climate_change
 WHERE Soil_Health_Index > 70 AND Irrigation_Access > 65);

#6 Years where temperature is lower than in all years with extreme weather > 8
SELECT distinct Year FROM climate_change WHERE Average_Temperature_C < ALL (SELECT Average_Temperature_C 
   FROM climate_change WHERE Extreme_Weather_Events >8 );

#7 Crops that always give better yield than wheat 
SELECT DISTINCT Crop_Type FROM climate_change WHERE Crop_Yield_MT_per_HA > ALL (SELECT Crop_Yield_MT_per_HA 
FROM climate_change WHERE Crop_Type = 'Wheat');

#8 Top 10 crops which shows average yield
SELECT Crop_Type,AVG(Crop_Yield_MT_per_HA) AS Avg_Yield FROM climate_change GROUP BY Crop_Type
ORDER BY Avg_Yield DESC LIMIT 10;

#9 Crops With Yield Higher Than the Average Across All Crops
SELECT DISTINCT Crop_Type FROM climate_change
WHERE Crop_Yield_MT_per_HA > (SELECT AVG(Crop_Yield_MT_per_HA) FROM climate_change);

#10 Top 5 Crops that maintain high yield even under extreme weather
SELECT Crop_Type,AVG(Crop_Yield_MT_per_HA) AS High_Yield FROM climate_change
WHERE Extreme_Weather_Events >= 5 GROUP BY Crop_Type ORDER BY High_Yield DESC LIMIT 5;

#11 Crops that perform Well on Healthy Soil
SELECT Crop_Type,AVG(Crop_Yield_MT_per_HA)AS Avg_Yield,Soil_Health_Index FROM climate_change WHERE Soil_Health_Index > 75
GROUP BY Crop_Type,Soil_Health_Index ORDER BY Avg_Yield DESC;

#12 Avg crop yield depends on adaptation strategies
SELECT Adaptation_Strategies,AVG(Crop_Yield_MT_per_HA) AS Avg_Yield FROM climate_change 
GROUP BY Adaptation_Strategies ORDER BY Avg_Yield DESC;

#13 Crop and region show more than average economic impact
SELECT Crop_Type, Region, AVG(Economic_Impact_Million_USD) AS Avg_Impact FROM climate_change GROUP BY Crop_Type, Region
HAVING AVG(Economic_Impact_Million_USD) > (SELECT AVG(Economic_Impact_Million_USD)FROM climate_change);

#14  Crop-region combos that have seen more than 3 extreme weather events per year on average
SELECT distinct Crop_Type, Region, AVG(Extreme_Weather_Events) AS Avg_Events
FROM climate_change GROUP BY Crop_Type, Region HAVING AVG(Extreme_Weather_Events) > 3;

#15 Crop yields higher than the minimum yield of any country
SELECT Crop_Type, Country, Crop_Yield_MT_per_HA FROM climate_change WHERE Crop_Yield_MT_per_HA > ANY (
SELECT MIN(Crop_Yield_MT_per_HA) FROM climate_change GROUP BY Country);

#16 Crops in regions which uses lowest irrigation process
SELECT Region, Crop_Type, MIN(Irrigation_Access) AS Min_Irrigation FROM climate_change
GROUP BY Region, Crop_Type ORDER BY Region, Min_Irrigation;

#17 Regions with more than 2 crops which is economically down
SELECT Region FROM climate_change WHERE Economic_Impact_Million_USD <80 GROUP BY Region
HAVING COUNT(DISTINCT Crop_Type) > 2;

#18 Regions where ANY crops have at least 60% irrigation access
SELECT Region FROM climate_change  WHERE 60 >= ANY ( SELECT Irrigation_Access
FROM climate_change);

#19 Count how many crops in each region have irrigation access below 40%
SELECT Region, COUNT(*) AS Low_Irrigation_Crops FROM climate_change
WHERE Irrigation_Access < 40 GROUP BY Region;

#20 Average crop yield by C02 emission range
SELECT CASE WHEN CO2_Emissions_MT < 50 THEN 'Low CO2' WHEN CO2_Emissions_MT BETWEEN 50 AND 100 THEN 'Medium CO2' ELSE 'High CO2'
END AS CO2_Level, AVG(Crop_Yield_MT_per_HA) AS Avg_Crop_Yield FROM climate_change GROUP BY CO2_Level;

#21 Yearly correlation between Co2 emission and crop harvest
SELECT Year,AVG(CO2_Emissions_mt) AS Avg_CO2,AVG(Crop_Yield_MT_per_HA) AS Avg_Yield
FROM climate_change GROUP BY Year ORDER BY Year desc;

#22 Total economic impact by CO2 emission ranges
SELECT CASE WHEN CO2_Emissions_mt < 65 THEN 'Low CO2' WHEN CO2_Emissions_mt BETWEEN 50 AND 60 THEN 'Medium CO2' ELSE 'High CO2'
END AS CO2_Category,SUM(Economic_Impact_Million_USD) AS Total_Economic_Impact
FROM climate_change GROUP BY CO2_Category;

#23 Crops Respond Best to a Specific Strategy (eg water management)
SELECT Crop_Type, AVG(Crop_Yield_MT_per_HA) AS Avg_Yield FROM climate_change
WHERE Adaptation_Strategies = 'water management' GROUP BY Crop_Type ORDER BY Avg_yield DESC;

#24 Adaptation Strategies That Result in higher Economic impact
SELECT Adaptation_Strategies,Economic_Impact_Million_USD FROM climate_change
GROUP BY Adaptation_Strategies,Economic_Impact_Million_USD HAVING AVG(Economic_Impact_Million_USD) >70;

#25 Crops Most Sensitive to Low precipitation
SELECT Crop_Type,AVG(Crop_Yield_MT_per_HA) AS Avg_Yield FROM climate_change
WHERE Total_Precipitation_mm < 250 GROUP BY Crop_Type ORDER BY Avg_Yield ASC LIMIT 5;

#26 Regions which faced economic Loss due to high rainfall conditions 
SELECT distinct Region, SUM(Economic_Impact_Million_USD) AS Total_Loss FROM climate_change WHERE total_Precipitation_mm > 700
GROUP BY Region ORDER BY Total_Loss DESC;

#adaptation strategy which cause high yield
highest crop yield
crop type having co2 emissions
year wise trend of crops
avg crop yield across temp ranges










