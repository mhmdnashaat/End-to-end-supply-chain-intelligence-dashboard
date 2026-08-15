USE SupplyChainDWH;

SELECT COUNT(*) AS Row_Count
FROM Bronze.Customers;

SELECT COUNT(*) AS Row_Count
FROM Bronze.Products;

SELECT COUNT(*) AS Row_Count
FROM Bronze.Orders;

SELECT COUNT(*) AS Row_Count
FROM Bronze.Salesman;



------------------- Customers -------------------
----1- NULLs & Blank Values----------

select * from Bronze.Customers

SELECT

    SUM(CASE 
        WHEN Customer_Id IS NULL OR LTRIM(RTRIM(Customer_Id)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Id_Null_Blank,

    SUM(CASE 
        WHEN Customer_Fname IS NULL OR LTRIM(RTRIM(Customer_Fname)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Fname_Null_Blank,

    SUM(CASE 
        WHEN Customer_Lname IS NULL OR LTRIM(RTRIM(Customer_Lname)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Lname_Null_Blank,

    SUM(CASE 
        WHEN Customer_Email IS NULL OR LTRIM(RTRIM(Customer_Email)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Email_Null_Blank,

    SUM(CASE 
        WHEN Customer_Password IS NULL OR LTRIM(RTRIM(Customer_Password)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Password_Null_Blank,

    SUM(CASE 
        WHEN Customer_Segment IS NULL OR LTRIM(RTRIM(Customer_Segment)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Segment_Null_Blank,

    SUM(CASE 
        WHEN Customer_City IS NULL OR LTRIM(RTRIM(Customer_City)) = '' 
        THEN 1 ELSE 0 END) AS Customer_City_Null_Blank,

    SUM(CASE 
        WHEN Customer_State IS NULL OR LTRIM(RTRIM(Customer_State)) = '' 
        THEN 1 ELSE 0 END) AS Customer_State_Null_Blank,

    SUM(CASE 
        WHEN Customer_Street IS NULL OR LTRIM(RTRIM(Customer_Street)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Street_Null_Blank,

    SUM(CASE 
        WHEN Customer_Zipcode IS NULL OR LTRIM(RTRIM(Customer_Zipcode)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Zipcode_Null_Blank,

    SUM(CASE 
        WHEN Customer_Country IS NULL OR LTRIM(RTRIM(Customer_Country)) = '' 
        THEN 1 ELSE 0 END) AS Customer_Country_Null_Blank,

    SUM(CASE 
        WHEN Latitude IS NULL OR LTRIM(RTRIM(Latitude)) = '' 
        THEN 1 ELSE 0 END) AS Latitude_Null_Blank,

    SUM(CASE 
        WHEN Longitude IS NULL OR LTRIM(RTRIM(Longitude)) = '' 
        THEN 1 ELSE 0 END) AS Longitude_Null_Blank,

    SUM(CASE 
        WHEN Customer_Birth_Date IS NULL OR LTRIM(RTRIM(Customer_Birth_Date)) = '' 
        THEN 1 ELSE 0 END) AS Birth_Date_Null_Blank

FROM Bronze.Customers;


SELECT Customer_Lname , *
FROM Bronze.Customers
WHERE Customer_Lname is null;

-----Validation----

SELECT *
FROM Bronze.Customers
WHERE TRY_CAST(Customer_Id as int) is null;

SELECT *
FROM Bronze.Customers
WHERE TRY_CAST(Customer_Birth_Date AS DATE) IS NULL;
  

SELECT * 
FROM Bronze.Customers
WHERE TRY_CAST(Latitude as decimal) is null;

SELECT * 
FROM Bronze.Customers
WHERE TRY_CAST(Longitude as decimal) is null;

----------------Distinct/Categorical Values.---------

SELECT
    Customer_Segment,
    COUNT(*) AS Row_Count
FROM Bronze.Customers
GROUP BY Customer_Segment
ORDER BY Row_Count DESC;


SELECT
    Customer_Country,
    COUNT(*) AS Row_Count
FROM Bronze.Customers
GROUP BY Customer_Country
ORDER BY Row_Count DESC;



SELECT
    Customer_State,
    COUNT(*) AS Row_Count
FROM Bronze.Customers
GROUP BY Customer_State
ORDER BY Row_Count DESC;


SELECT
    Customer_City,
    COUNT(*) AS Row_Count
FROM Bronze.Customers
GROUP BY Customer_City
ORDER BY Row_Count DESC;

SELECT
    Customer_Zipcode,
    COUNT(*) AS Row_Count
FROM Bronze.Customers
GROUP BY Customer_Zipcode
ORDER BY Row_Count DESC;



-------- CHECK DUPLICATE ---------

select Customer_Id,COUNT(*) as count_dup
from Bronze.Customers
group by Customer_Id
having COUNT(*)>1;




--------------Products-----

----1- NULLs & Blank Values----------------

select * from Bronze.Products

SELECT

    SUM(CASE 
        WHEN Product_Card_Id IS NULL OR LTRIM(RTRIM(Product_Card_Id)) = '' 
        THEN 1 ELSE 0 END) AS Product_Card_Id_Null_Blank,

    SUM(CASE 
        WHEN Product_Name IS NULL OR LTRIM(RTRIM(Product_Name)) = '' 
        THEN 1 ELSE 0 END) AS Product_Name_Null_Blank,

    SUM(CASE 
        WHEN Product_Price IS NULL OR LTRIM(RTRIM(Product_Price)) = '' 
        THEN 1 ELSE 0 END) AS Product_Price_Null_Blank,

    SUM(CASE 
        WHEN Product_Status IS NULL OR LTRIM(RTRIM(Product_Status)) = '' 
        THEN 1 ELSE 0 END) AS Product_Status_Null_Blank,

    SUM(CASE 
        WHEN Product_Description IS NULL OR LTRIM(RTRIM(Product_Description)) = '' 
        THEN 1 ELSE 0 END) AS Product_Description_Null_Blank,

    SUM(CASE 
        WHEN Category_Id IS NULL OR LTRIM(RTRIM(Category_Id)) = '' 
        THEN 1 ELSE 0 END) AS Category_Id_Null_Blank,

    SUM(CASE 
        WHEN Category_Name IS NULL OR LTRIM(RTRIM(Category_Name)) = '' 
        THEN 1 ELSE 0 END) AS Category_Name_Null_Blank,

    SUM(CASE 
        WHEN Department_Id IS NULL OR LTRIM(RTRIM(Department_Id)) = '' 
        THEN 1 ELSE 0 END) AS Department_Id_Null_Blank,

    SUM(CASE 
        WHEN Department_Name IS NULL OR LTRIM(RTRIM(Department_Name)) = '' 
        THEN 1 ELSE 0 END) AS Department_Name_Null_BlanK

    
FROM Bronze.Products;



-----Validation----

SELECT *
FROM Bronze.Products
WHERE TRY_CAST(Product_Card_Id as int) is null;

SELECT *
FROM Bronze.Products
WHERE TRY_CAST(Product_Price as decimal(18,2)) is null;

SELECT *
FROM Bronze.Products
WHERE TRY_CAST(Category_Id as int) is null;


SELECT *
FROM Bronze.Products
WHERE TRY_CAST(Department_Id as int) is null;




------------Distinct / Categorical Values.-----

SELECT
  Product_Card_Id,
    COUNT(*) AS Row_Count
FROM Bronze.Products
GROUP BY Product_Card_Id
ORDER BY Row_Count DESC;


SELECT
    Product_Status,
    COUNT(*) AS Row_Count
FROM Bronze.Products
GROUP BY Product_Status
ORDER BY Row_Count DESC;


SELECT
    Product_Name,
    COUNT(*) AS Row_Count
FROM Bronze.Products
GROUP BY Product_Name
ORDER BY Row_Count DESC;

SELECT
    Category_Name,
    COUNT(*) AS Row_Count
FROM Bronze.Products
GROUP BY Category_Name
ORDER BY Row_Count DESC;

SELECT
    Department_Name,
    COUNT(*) AS Row_Count
FROM Bronze.Products
GROUP BY Department_Name
ORDER BY Row_Count DESC;


-------- CHECK DUPLICATE ---------

SELECT Product_Card_Id,COUNT(*) as count_dup
FROM Bronze.Products
GROUP BY Product_Card_Id
HAVING COUNT(*)>1;




----------------SalesMan--------------

----------------NULLs & Blank Values


SELECT * 
FROM Bronze.Salesman;



SELECT

    SUM(CASE 
        WHEN Salesman_Id IS NULL OR LTRIM(RTRIM(Salesman_Id)) = '' 
        THEN 1 ELSE 0 END) AS Salesman_Id_Null_Blank,

    SUM(CASE 
        WHEN Salesman_Fname IS NULL OR LTRIM(RTRIM(Salesman_Fname)) = '' 
        THEN 1 ELSE 0 END) AS Salesman_Fname_Null_Blank,

    SUM(CASE 
        WHEN Salesman_Lname IS NULL OR LTRIM(RTRIM(Salesman_Lname)) = '' 
        THEN 1 ELSE 0 END) AS Salesman_Lname_Null_Blank,

    SUM(CASE 
        WHEN Salesman_Email IS NULL OR LTRIM(RTRIM(Salesman_Email)) = '' 
        THEN 1 ELSE 0 END) AS Salesman_Email_Null_Blank,

    SUM(CASE 
        WHEN Market IS NULL OR LTRIM(RTRIM(Market)) = '' 
        THEN 1 ELSE 0 END) AS Market_Null_Blank,

    SUM(CASE 
        WHEN Region IS NULL OR LTRIM(RTRIM(Region)) = '' 
        THEN 1 ELSE 0 END) AS Region_Null_Blank,

    SUM(CASE 
        WHEN Hire_Date IS NULL OR LTRIM(RTRIM(Hire_Date)) = '' 
        THEN 1 ELSE 0 END) AS Hire_Date_Null_Blank,

    SUM(CASE 
        WHEN Commission_Rate IS NULL OR LTRIM(RTRIM(Commission_Rate)) = '' 
        THEN 1 ELSE 0 END) AS Commission_Rate_Null_Blank

FROM Bronze.Salesman;


-----Validation----

SELECT *
FROM Bronze.Salesman
WHERE TRY_CAST(Salesman_Id as int) is null;

SELECT *
FROM Bronze.Salesman
WHERE TRY_CAST(Hire_Date as date) is null;


SELECT *
FROM Bronze.Salesman
WHERE TRY_CAST(Commission_Rate as decimal(18,2)) is null;


------------Distinct / Categorical Values.-----

SELECT
  Salesman_Fname ,
    COUNT(*) AS Row_Count
FROM Bronze.Salesman
GROUP BY Salesman_Fname
ORDER BY Row_Count DESC;

SELECT
  Salesman_Lname ,
    COUNT(*) AS Row_Count
FROM Bronze.Salesman
GROUP BY Salesman_Lname
ORDER BY Row_Count DESC;


SELECT
  Salesman_Email ,
    COUNT(*) AS Row_Count
FROM Bronze.Salesman
GROUP BY Salesman_Email
ORDER BY Row_Count DESC;


SELECT
  Market ,
    COUNT(*) AS Row_Count
FROM Bronze.Salesman
GROUP BY Market
ORDER BY Row_Count DESC;

SELECT
  Region ,
    COUNT(*) AS Row_Count
FROM Bronze.Salesman
GROUP BY Region
ORDER BY Row_Count DESC;



-------- CHECK DUPLICATE ---------

SELECT Salesman_Id,COUNT(*) as count_dup
FROM Bronze.Salesman
GROUP BY Salesman_Id
HAVING COUNT(*)>1;



--------------- ORDERS Table -----

-----------------Nulls &blanks--------------
SELECT
    COUNT(*) AS Total_Rows,

    SUM(CASE WHEN Order_Item_Id IS NULL OR LTRIM(RTRIM(Order_Item_Id)) = '' THEN 1 ELSE 0 END) AS Order_Item_Id_Null_Blank,
    SUM(CASE WHEN Order_Id IS NULL OR LTRIM(RTRIM(Order_Id)) = '' THEN 1 ELSE 0 END) AS Order_Id_Null_Blank,
    SUM(CASE WHEN Customer_Id IS NULL OR LTRIM(RTRIM(Customer_Id)) = '' THEN 1 ELSE 0 END) AS Customer_Id_Null_Blank,
    SUM(CASE WHEN Product_Card_Id IS NULL OR LTRIM(RTRIM(Product_Card_Id)) = '' THEN 1 ELSE 0 END) AS Product_Card_Id_Null_Blank,
    SUM(CASE WHEN [Type] IS NULL OR LTRIM(RTRIM([Type])) = '' THEN 1 ELSE 0 END) AS Type_Null_Blank,
    SUM(CASE WHEN Days_for_shipping_real IS NULL OR LTRIM(RTRIM(Days_for_shipping_real)) = '' THEN 1 ELSE 0 END) AS shipping_real_Null_Blank,
    SUM(CASE WHEN Days_for_shipment_scheduled IS NULL OR LTRIM(RTRIM(Days_for_shipment_scheduled)) = '' THEN 1 ELSE 0 END) AS shipment_scheduled_Null_Blank,
    SUM(CASE WHEN Benefit_per_order IS NULL OR LTRIM(RTRIM(Benefit_per_order)) = '' THEN 1 ELSE 0 END) AS Benefit_per_order_Null_Blank,
    SUM(CASE WHEN Delivery_Status IS NULL OR LTRIM(RTRIM(Delivery_Status)) = '' THEN 1 ELSE 0 END) AS Delivery_Status_Null_Blank,
    SUM(CASE WHEN Late_delivery_risk IS NULL OR LTRIM(RTRIM(Late_delivery_risk)) = '' THEN 1 ELSE 0 END) AS Late_delivery_risk_Null_Blank,
    SUM(CASE WHEN Order_Item_Quantity IS NULL OR LTRIM(RTRIM(Order_Item_Quantity)) = '' THEN 1 ELSE 0 END) AS Order_Item_Quantity_Null_Blank,
    SUM(CASE WHEN salesman_id IS NULL OR LTRIM(RTRIM(salesman_id)) = '' THEN 1 ELSE 0 END) AS Salesman_Id_Null_Blank,
    SUM(CASE WHEN Order_Item_Discount IS NULL OR LTRIM(RTRIM(Order_Item_Discount)) = '' THEN 1 ELSE 0 END) AS Order_Item_Discount_Null_Blank,
    SUM(CASE WHEN Market IS NULL OR LTRIM(RTRIM(Market)) = '' THEN 1 ELSE 0 END) AS Market_Null_Blank,
    SUM(CASE WHEN Order_Region IS NULL OR LTRIM(RTRIM(Order_Region)) = '' THEN 1 ELSE 0 END) AS Order_Region_Product_Price_Null_Blank,
    SUM(CASE WHEN Order_Item_Total IS NULL OR LTRIM(RTRIM(Order_Item_Total)) = '' THEN 1 ELSE 0 END) AS Order_Item_Total_Null_Blank,
    SUM(CASE WHEN Order_Item_Profit_Ratio IS NULL OR LTRIM(RTRIM(Order_Item_Profit_Ratio)) = '' THEN 1 ELSE 0 END) AS Order_Item_Profit_Ratio_Null_Blank,
    SUM(CASE WHEN Order_State IS NULL OR LTRIM(RTRIM(Order_State)) = '' THEN 1 ELSE 0 END) AS Order_State_Null_Blank,
    SUM(CASE WHEN Order_Zipcode IS NULL OR LTRIM(RTRIM(Order_Zipcode)) = '' THEN 1 ELSE 0 END) AS Order_Zipcode_Null_Blank,
    SUM(CASE WHEN order_date_DateOrders IS NULL OR LTRIM(RTRIM(order_date_DateOrders)) = '' THEN 1 ELSE 0 END) AS order_date_DateOrdersDateOrders_Null_Blank,
    SUM(CASE WHEN shipping_date_DateOrders IS NULL OR LTRIM(RTRIM(shipping_date_DateOrders)) = '' THEN 1 ELSE 0 END) AS shipping_date_DateOrders_Null_Blank,
    SUM(CASE WHEN Order_Status IS NULL OR LTRIM(RTRIM(Order_Status)) = '' THEN 1 ELSE 0 END) AS Order_Status_Null_Blank,
    SUM(CASE WHEN Shipping_Mode IS NULL OR LTRIM(RTRIM(Shipping_Mode)) = '' THEN 1 ELSE 0 END) AS Shipping_Mode_Null_Blank
 From Bronze.Orders


 
SELECT  * 
FROM Bronze.Orders;


------- Validation -----


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Id as int) is null;


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Item_Id as int) is null;


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Customer_Id as int) is null;


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Product_Card_Id as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(salesman_id as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Days_for_shipping_real as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Days_for_shipment_scheduled as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Late_delivery_risk as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Item_Quantity as int) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Item_Discount as decimal(12,2)) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Item_Profit_Ratio as decimal(12,2)) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Order_Item_Total as decimal(12,2)) is null;


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(Benefit_per_order as decimal(12,2)) is null;


SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(order_date_DateOrders as date) is null;

SELECT *
FROM Bronze.Orders
WHERE TRY_CAST(shipping_date_DateOrders as date) is null;


---------------- Distinct / Categorical Values --

SELECT
    [Type],
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY [Type]
ORDER BY Row_Count DESC;


SELECT
    Delivery_Status,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Delivery_Status
ORDER BY Row_Count DESC;

SELECT
   Market,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Market
ORDER BY Row_Count DESC;


SELECT
   Order_Region,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Order_Region
ORDER BY Row_Count DESC;

SELECT
   Order_State,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Order_State
ORDER BY Row_Count DESC;


 SELECT
   Order_Status,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Order_Status
ORDER BY Row_Count DESC;  



 SELECT
   Shipping_Mode,
    COUNT(*) AS Row_Count
FROM Bronze.Orders
GROUP BY Shipping_Mode
ORDER BY Row_Count DESC;  


-------- CHECK DUPLICATE ---------

SELECT Order_Item_Id,COUNT(*) as count_dup
FROM Bronze.Orders
GROUP BY Order_Item_Id
HAVING COUNT(*)>1;



------------Orphan Records----


select O.*
from Bronze.Orders AS O
left join Bronze.Customers as c
  on TRY_CAST(O.customer_id as int ) = TRY_CAST(c.customer_id as int )
 where c.customer_id is null ;


select O.*
from Bronze.Orders AS O
 left join Bronze.Products as p
    on TRY_CAST(o.Product_Card_Id as int ) = TRY_CAST(p.Product_Card_Id as int )
 where p.Product_Card_Id is null ;


select O.*
from Bronze.Orders AS O
left join Bronze.Salesman as s
  on TRY_CAST(O.salesman_id as int ) = TRY_CAST(S.Salesman_Id as int )
 where S.Salesman_Id is null ;


