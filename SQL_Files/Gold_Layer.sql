USE SupplyChainDWH;
GO


SELECT
    MIN(order_date_DateOrders) AS Min_Order_Date,
    MAX(order_date_DateOrders) AS Max_Order_Date,

    MIN(shipping_date_DateOrders) AS Min_Shipping_Date,
    MAX(shipping_date_DateOrders) AS Max_Shipping_Date
FROM Silver.Orders;


-- Create DimDate
CREATE TABLE Gold.DimDate
(
    Date_Key        INT PRIMARY KEY,
    Full_Date       DATE NOT NULL,
    Day             INT NOT NULL,
    Month           INT NOT NULL,
    Month_Name      VARCHAR(20) NOT NULL,
    Quarter         INT NOT NULL,
    Year            INT NOT NULL,
    Day_Name        VARCHAR(20) NOT NULL,
    Day_of_Week     INT NOT NULL
);
GO


-- Get the full date range from both Order Date and Shipping Date
DECLARE @MinDate DATE;
DECLARE @MaxDate DATE;

SELECT
    @MinDate = MIN(DateValue),
    @MaxDate = MAX(DateValue)
FROM
(
    SELECT CAST(order_date_DateOrders AS DATE) AS DateValue
    FROM Silver.Orders
    WHERE order_date_DateOrders IS NOT NULL

    UNION ALL

    SELECT CAST(shipping_date_DateOrders AS DATE) AS DateValue
    FROM Silver.Orders
    WHERE shipping_date_DateOrders IS NOT NULL
) AS AllDates;


-- Generate and insert all dates
;WITH DateSeries AS
(
    SELECT @MinDate AS Full_Date

    UNION ALL

    SELECT DATEADD(DAY, 1, Full_Date)
    FROM DateSeries
    WHERE Full_Date < @MaxDate
)

INSERT INTO Gold.DimDate
(
    Date_Key,
    Full_Date,
    Day,
    Month,
    Month_Name,
    Quarter,
    Year,
    Day_Name,
    Day_of_Week
)
SELECT
    YEAR(Full_Date) * 10000
        + MONTH(Full_Date) * 100
        + DAY(Full_Date) AS Date_Key,

    Full_Date,

    DAY(Full_Date) AS Day,

    MONTH(Full_Date) AS Month,

    DATENAME(MONTH, Full_Date) AS Month_Name,

    DATEPART(QUARTER, Full_Date) AS Quarter,

    YEAR(Full_Date) AS Year,

    DATENAME(WEEKDAY, Full_Date) AS Day_Name,

    DATEPART(WEEKDAY, Full_Date) AS Day_of_Week

FROM DateSeries

OPTION (MAXRECURSION 0);
GO

SELECT
    MIN(Full_Date) AS Min_Date,
    MAX(Full_Date) AS Max_Date,
    COUNT(*) AS Total_Days
FROM Gold.DimDate;


----------- Customers -------

SELECT
Customer_Id,
Full_Name,
DATEDIFF(YEAR, Customer_Birth_Date, GETDATE())
- CASE
    WHEN DATEADD(
        YEAR,
        DATEDIFF(YEAR, Customer_Birth_Date, GETDATE()),
        Customer_Birth_Date
    ) > GETDATE()
    THEN 1
    ELSE 0
   END AS Age,
Customer_Segment,
Customer_City,
Customer_State,
Customer_Street,
Customer_Country,
Customer_Zipcode,
Latitude,
Longitude

INTO Gold.DimCustomers
FROM Silver.Customers

SELECT * FROM Gold.DimCustomers


ALTER TABLE Gold.DimCustomers
ALTER COLUMN Customer_Id INT NOT NULL;

ALTER TABLE Gold.DimCustomers
ADD CONSTRAINT PK_DimCustomers
PRIMARY KEY (Customer_Id);


------------Products-------

SELECT *
INTO Gold.DimProducts
FROM Silver.Products;


ALTER TABLE Gold.DimProducts
ALTER COLUMN Product_Card_Id INT NOT NULL;

ALTER TABLE Gold.DimProducts
ADD CONSTRAINT PK_DimProducts
PRIMARY KEY (Product_Card_Id);


---------SALESMAN------


SELECT *
INTO Gold.DimSalesman
FROM Silver.Salesman;

ALTER TABLE Gold.DimSalesman
ALTER COLUMN Salesman_Id INT NOT NULL;

ALTER TABLE Gold.DimSalesman
ADD CONSTRAINT PK_DimSalesman
PRIMARY KEY (Salesman_Id);


------------Orders------

SELECT
    -- Keys
    Order_Item_Id,
    Order_Id,
    Customer_Id,
    Product_Card_Id,
    salesman_id,

    -- Date Keys
    CONVERT(INT, FORMAT(order_date_DateOrders, 'yyyyMMdd')) AS Order_DateKey,
    CONVERT(INT, FORMAT(shipping_date_DateOrders, 'yyyyMMdd')) AS Shipping_DateKey,

    -- Order Information
    Type,
    Market,
    Order_Region,
    Order_State,

    -- Status
    Order_Status,
    Delivery_Status,
    Late_delivery_risk,

    -- Shipping
    Shipping_Mode,
    Days_for_shipping_real,
    Days_for_shipment_scheduled,

    -- Measures
    Order_Item_Quantity,
    Order_Item_Total,
    Order_Item_Discount,
    Order_Item_Profit_Ratio,
    Benefit_per_order

INTO Gold.FactOrders

FROM Silver.Orders;


SELECT *
FROM Gold.FactOrders


ALTER TABLE Gold.FactOrders
ALTER COLUMN Order_Item_Id INT NOT NULL;

ALTER TABLE Gold.FactOrders
ADD CONSTRAINT PK_FactOrders
PRIMARY KEY (Order_Item_Id);

---------FOREIGN KEYS


ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_FactOrders_Customers
FOREIGN KEY (Customer_Id)
REFERENCES Gold.DimCustomers(Customer_Id);


-- Product
ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_FactOrders_Products
FOREIGN KEY (Product_Card_Id)
REFERENCES Gold.DimProducts(Product_Card_Id);


-- Salesman
ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_FactOrders_Salesman
FOREIGN KEY (salesman_id)
REFERENCES Gold.DimSalesman(salesman_id);


-- Order Date
ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_FactOrders_OrderDate
FOREIGN KEY (Order_DateKey)
REFERENCES Gold.DimDate(Date_Key);


-- Shipping Date
ALTER TABLE Gold.FactOrders
ADD CONSTRAINT FK_FactOrders_ShippingDate
FOREIGN KEY (Shipping_DateKey)
REFERENCES Gold.DimDate(Date_Key);
GO


----------INDEX-------

CREATE INDEX IX_FactOrders_Customer_Id
ON Gold.FactOrders(Customer_Id);

CREATE INDEX IX_FactOrders_Product_Card_Id
ON Gold.FactOrders(Product_Card_Id);

CREATE INDEX IX_FactOrders_Salesman_Id
ON Gold.FactOrders(salesman_id);

CREATE INDEX IX_FactOrders_Order_DateKey
ON Gold.FactOrders(Order_DateKey);

CREATE INDEX IX_FactOrders_Shipping_DateKey
ON Gold.FactOrders(Shipping_DateKey);
