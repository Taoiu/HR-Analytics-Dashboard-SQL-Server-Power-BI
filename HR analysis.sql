                                   
                                   --Employee Overview
--1 What is the total number of employees?

SELECT COUNT(EmployeeNumber) Total_employees 
FROM Hr

--2 How many active employees have left the company?

SELECT COUNT(Attrition) Employees_left_the_company
FROM Hr
WHERE Attrition=1

--4 What is the employee attrition rate?

SELECT (COUNT(CASE WHEN Attrition=1 THEN 1 END)*100.0/COUNT(Attrition) ) AS Attrition_Rate 
FROM Hr

--5 What is the average employee age?

SELECT SUM(Age)/COUNT(AGE) AS Avg_Employee_Age
FROM Hr

--6 What is the average monthly income?

SELECT SUM(MonthlyIncome)/COUNT(MonthlyIncome) AS Avg_Monthly_Income
FROM Hr
--7 What is the average years at the company?

SELECT SUM(YearsAtCompany)/COUNT(YearsAtCompany) AS Avg_Years_At_company
FROM Hr


                                  --Department Analysis
--8 Which department has the highest number of employees?

SELECT Department,COUNT(Department) NumOfDepartmentEmployees
FROM Hr
GROUP BY Department
ORDER BY NumOfDepartmentEmployees DESC

--9 Which department has the highest attrition rate?

SELECT Department,(COUNT(CASE WHEN Attrition=1 THEN 1 END)*100.0/COUNT(Attrition) ) AS Attrition_Rate_ByDepartment
FROM Hr
GROUP BY Department
ORDER BY Attrition_Rate_ByDepartment DESC

--10 Which department has the highest average salary?

SELECT Department,SUM(MonthlyIncome)/COUNT(MonthlyIncome) AS Avg_Salary
FROM Hr
GROUP BY Department
ORDER BY Avg_Salary DESC

--11 Which department has the longest average tenure?

SELECT Department,SUM(YearsAtCompany)/COUNT(YearsAtCompany) AS Avg_Years_At_company_ByDepartment
FROM Hr
GROUP BY Department
ORDER BY Avg_Years_At_company_ByDepartment DESC

                                                --Salary Analysis
--12 What is the avg salary by department?

SELECT Department,SUM(MonthlyIncome)/COUNT(MonthlyIncome) AS Avg_Salary
FROM Hr
GROUP BY Department

--13 Which job role has the highest avg salary?

SELECT JobRole,SUM(MonthlyIncome)/COUNT(MonthlyIncome) AS Avg_Salary
FROM Hr
GROUP BY JobRole
ORDER BY Avg_Salary DESC

--14 Which salary range has the highest attrition?
SELECT * FROM HR
SELECT COUNT(
CASE
WHEN Attrition=1 AND MonthlyIncome BETWEEN 0 AND 3000  THEN 1
END) between_0_and_3k,COUNT(
CASE
WHEN Attrition=1 AND MonthlyIncome BETWEEN 3001 AND 6000  THEN 1
END) between_3k_and_6k,COUNT(
CASE
WHEN Attrition=1 AND MonthlyIncome BETWEEN 6001 AND 9000  THEN 1
END) between_6k_and_9k,COUNT(
CASE
WHEN Attrition=1 AND MonthlyIncome>9001  THEN 1
END) biggerThan_9k
FROM Hr

--15 Do employees with lower salariers leave more frequently? yes



                                                -- Employee Demographics

--16 What is the gender distribution?

SELECT COUNT(CASE WHEN Gender = 'Female' THEN 1 END) Female,
COUNT(CASE WHEN Gender = 'Male' THEN 1 END) Male
FROM HR

--17 Which gender has the highest attrition rate?

SELECT COUNT(CASE WHEN Gender = 'Female' AND Attrition=1 THEN 1 END) Female_Attrition,
COUNT(CASE WHEN Gender = 'Male' AND  Attrition=1 THEN 1 END) Male_Attrition
FROM HR

--18 Which age group has the highest attrition?

SELECT COUNT(CASE WHEN Age BETWEEN 18 AND 30 AND Attrition=1 THEN 1 END) BET_18_30,
COUNT(CASE WHEN Age BETWEEN 31 AND 44 AND Attrition=1 THEN 1 END) BET_31_44,
COUNT(CASE WHEN Age BETWEEN 45 AND 60 AND Attrition=1 THEN 1 END) BET_45_60
FROM Hr

--19 Are married employees less likely to leave? NO

SELECT COUNT(CASE WHEN MaritalStatus='Married' AND Attrition=1 THEN 1 END) Married_Attrition,
COUNT(CASE WHEN MaritalStatus='Single' AND Attrition=1 THEN 1 END) Single_Attrition,
COUNT(CASE WHEN MaritalStatus='Divorced' AND Attrition=1 THEN 1 END) Divorcerd_Attrition
FROM Hr

--20 Does education level affect attrition?

SELECT COUNT(CASE WHEN Education=1 AND Attrition=1 THEN 1 END) Level_1,
COUNT(CASE WHEN Education=2 AND Attrition=1 THEN 1 END) Level_2,
COUNT(CASE WHEN Education=3 AND Attrition=1 THEN 1 END) Level_3,
COUNT(CASE WHEN Education=4 AND Attrition=1 THEN 1 END) Level_4
FROM Hr

                                              --Job& Performance Analysis

--21 Which job role has the highest attrition rate?

SELECT JobRole,CAST(COUNT(CASE WHEN Attrition=1 THEN 1 END)*100.0/COUNT(Attrition) AS DECIMAL (5,2) )AS Attrition_by_jobrole
FROM Hr 
GROUP BY JobRole
ORDER BY Attrition_by_jobrole DESC

--22 Does overtime increase attrition? No

SELECT COUNT(CASE WHEN OverTime=1 AND Attrition=1 THEN 1 END)*100.0/COUNT(OverTime) OverTimer_att,
COUNT(CASE WHEN OverTime=1 AND Attrition=0 THEN 1 END)*100.0/COUNT(OverTime) No_Over_time
FROM Hr

--23 Does job satisfation affect attrition?

SELECT COUNT(CASE WHEN JobSatisfaction=1 AND Attrition=1 THEN 1 END)*100.0/COUNT(JobSatisfaction) Level_1,
COUNT(CASE WHEN JobSatisfaction=2 AND Attrition=1 THEN 1 END)*100.0/COUNT(JobSatisfaction) Level_2,
COUNT(CASE WHEN JobSatisfaction=3 AND Attrition=1 THEN 1 END)*100.0/COUNT(JobSatisfaction) Level_3,
COUNT(CASE WHEN JobSatisfaction=4 AND Attrition=1 THEN 1 END)*100.0/COUNT(JobSatisfaction) Level_4
FROM Hr

--24 Does work-life belance affect attrition?

SELECT COUNT(CASE WHEN WorkLifeBalance=1 AND Attrition=1 THEN 1 END)*100.0/COUNT(WorkLifeBalance) Poor,
COUNT(CASE WHEN WorkLifeBalance=2 AND Attrition=1 THEN 1 END)*100.0/COUNT(WorkLifeBalance) Good,
COUNT(CASE WHEN WorkLifeBalance=3 AND Attrition=1 THEN 1 END)*100.0/COUNT(WorkLifeBalance) Better,
COUNT(CASE WHEN WorkLifeBalance=4 AND Attrition=1 THEN 1 END)*100.0/COUNT(WorkLifeBalance) Best
FROM Hr

--25 Does performance rating influence attrition?

SELECT COUNT(CASE WHEN PerformanceRating=3 AND Attrition=1 THEN 1 END)*100.0/COUNT(PerformanceRating) Level_3,
COUNT(CASE WHEN PerformanceRating=4 AND Attrition=1 THEN 1 END)*100.0/COUNT(PerformanceRating) Level_4
FROM Hr

                                                     --Experience Analysis
--26 Which tenure group has the highest attrition?

SELECT COUNT(CASE WHEN YearsAtCompany BETWEEN 0 AND 14 AND Attrition=1 THEN 1 END) BET_0_14,
COUNT(CASE WHEN YearsAtCompany BETWEEN 15 AND 31 AND Attrition=1 THEN 1 END) BET_15_31,
COUNT(CASE WHEN YearsAtCompany BETWEEN 45 AND 60 AND Attrition=1 THEN 1 END) BET_32_40
FROM hr

--27 How does years since last promotion affect attrition?

SELECT COUNT(CASE WHEN YearsAtCompany BETWEEN 0 AND 5 AND Attrition=1 THEN 1 END)*100.0/COUNT(YearsAtCompany) BET_0_5,
COUNT(CASE WHEN YearsAtCompany BETWEEN 6 AND 10 AND Attrition=1 THEN 1 END)*100.0/COUNT(YearsAtCompany)  BET_6_10,
COUNT(CASE WHEN YearsAtCompany BETWEEN 11 AND 15 AND Attrition=1 THEN 1 END)*100.0/COUNT(YearsAtCompany)  BET_11_15
FROM hr
--28 Do employees with frequent promotions stay longer?YES


                                                     -- Business Insights