USE SupplyChainDWH;


-----------Customers-----

SELECT *
FROM Bronze.Customers;


SELECT
    TRY_CAST(Customer_Id AS INT) AS Customer_Id,

    NULLIF(LTRIM(RTRIM(Customer_Fname)), '') AS Customer_Fname,

    NULLIF(LTRIM(RTRIM(Customer_Lname)), '') AS Customer_Lname,

    CONCAT_WS(
        ' ',
        NULLIF(LTRIM(RTRIM(Customer_Fname)), ''),
        NULLIF(LTRIM(RTRIM(Customer_Lname)), '')
    ) AS Full_Name,

    NULLIF(LTRIM(RTRIM(Customer_Email)), '') AS Customer_Email,

    NULLIF(LTRIM(RTRIM(Customer_Password)), '') AS Customer_Password,

    NULLIF(LTRIM(RTRIM(Customer_Segment)), '') AS Customer_Segment,

    NULLIF(LTRIM(RTRIM(Customer_City)), '') AS Customer_City,

    NULLIF(LTRIM(RTRIM(Customer_State)), '') AS Customer_State,

    NULLIF(LTRIM(RTRIM(Customer_Street)), '') AS Customer_Street,

    NULLIF(LTRIM(RTRIM(Customer_Zipcode)), '') AS Customer_Zipcode,

    NULLIF(LTRIM(RTRIM(Customer_Country)), '') AS Customer_Country,

    TRY_CAST(LTRIM(RTRIM(Latitude)) AS DECIMAL(10,6)) AS Latitude,

    TRY_CAST(LTRIM(RTRIM(Longitude)) AS DECIMAL(10,6)) AS Longitude,

    TRY_CAST(LTRIM(RTRIM(Customer_Birth_Date)) AS DATE) AS Customer_Birth_Date

INTO Silver.Customers

FROM Bronze.Customers;


SELECT Customer_Lname,Customer_Street
FROM Silver.Customers
WHERE Customer_Street = '51131 Garner Forks Apt. 865' ;


------------Product ------

SELECT *
FROM Bronze.Products;

SELECT
    TRY_CAST(Product_Card_Id AS INT) AS Product_Card_Id,

    NULLIF(LTRIM(RTRIM(Product_Name)), '') AS Product_Name,

    TRY_CAST(LTRIM(RTRIM(Product_Price)) AS DECIMAL(18,2)) AS Product_Price,

    TRY_CAST(Category_Id AS INT) AS Category_Id,

    NULLIF(LTRIM(RTRIM(Category_Name)), '') AS Category_Name,

    TRY_CAST(Department_Id AS INT) AS Department_Id,

    NULLIF(LTRIM(RTRIM(Department_Name)), '') AS Department_Name

INTO Silver.Products

FROM Bronze.Products;

SELECT *
FROM Silver.Products;


---------------------------------------------------------------Salesman--------

SELECT *
FROM Bronze.Salesman;

SELECT
    TRY_CAST(Salesman_Id AS INT) AS Salesman_Id,

    CONCAT(
        LTRIM(RTRIM(Salesman_Fname)),
        ' ',
        LTRIM(RTRIM(Salesman_Lname))
    ) AS Full_Name,

    LTRIM(RTRIM(Salesman_Email)) AS Salesman_Email,

    LTRIM(RTRIM(Market)) AS Market,

    REPLACE(
        REPLACE(
            REPLACE(LTRIM(RTRIM(Region)), '  ', ' '),
            '  ', ' '
        ),
        '  ', ' '
    ) AS Region,

    TRY_CAST(Hire_Date AS DATE) AS Hire_Date,

    TRY_CAST(Commission_Rate AS DECIMAL(10,4)) AS Commission_Rate

INTO Silver.Salesman
FROM Bronze.Salesman;


SELECT
    Market,
    COUNT(*) AS Row_Count
FROM Silver.Salesman
GROUP BY Market
ORDER BY Row_Count DESC;

---------------------------------------------------------------Orders----------------------------------------
SELECT *
FROM Bronze.Orders;

SELECT
    
    -- IDs


    TRY_CAST(Order_Id AS INT)
        AS Order_Id,

    TRY_CAST(Order_Item_Id AS INT)
        AS Order_Item_Id,

    TRY_CAST(Customer_Id AS INT)
        AS Customer_Id,

    TRY_CAST(Product_Card_Id AS INT)
        AS Product_Card_Id,


    -- =========================
    -- Type
    -- =========================

    CASE
        WHEN LOWER(REPLACE(LTRIM(RTRIM(Type)), ' ', '')) = 'cash'
            THEN 'Cash'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Type)), ' ', '')) = 'payment'
            THEN 'Payment'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Type)), ' ', '')) = 'debit'
            THEN 'Debit'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Type)), ' ', '')) = 'TRANSFER'
            THEN 'Transfer'
        ELSE
            LTRIM(RTRIM(Type))
    END AS Type,


    -- =========================
    -- Shipping Days
    -- =========================

    TRY_CAST(
        Days_for_shipping_real AS INT) AS Days_for_shipping_real,

    TRY_CAST(
        Days_for_shipment_scheduled AS INT) AS Days_for_shipment_scheduled,


    -- =========================
    -- Benefit
    -- =========================

    TRY_CAST(
        Benefit_per_order AS DECIMAL(18,6)) AS Benefit_per_order,


    -- =========================
    -- Delivery Status
    -- =========================

    CASE
        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            LTRIM(RTRIM(Delivery_Status)),
                            ' ', ''
                        ),
                        CHAR(9), ''
                    ),
                    CHAR(13), ''
                ),
                CHAR(10), ''
            )
        ) = 'latedelivery'
            THEN 'Late delivery'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            LTRIM(RTRIM(Delivery_Status)),
                            ' ', ''
                        ),
                        CHAR(9), ''
                    ),
                    CHAR(13), ''
                ),
                CHAR(10), ''
            )
        ) = 'advanceshipping'
            THEN 'Advance shipping'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            LTRIM(RTRIM(Delivery_Status)),
                            ' ', ''
                        ),
                        CHAR(9), ''
                    ),
                    CHAR(13), ''
                ),
                CHAR(10), ''
            )
        ) = 'shippingontime'
            THEN 'Shipping on time'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(
                        REPLACE(
                            LTRIM(RTRIM(Delivery_Status)),
                            ' ', ''
                        ),
                        CHAR(9), ''
                    ),
                    CHAR(13), ''
                ),
                CHAR(10), ''
            )
        ) = 'shippingcanceled'
            THEN 'Shipping canceled'

        ELSE LTRIM(RTRIM(Delivery_Status))
    END AS Delivery_Status,


    -- =========================
    -- Late Delivery Risk
    -- =========================

    TRY_CAST(
        NULLIF(LTRIM(RTRIM(Late_delivery_risk)), '')
        AS INT
    ) AS Late_delivery_risk,


    -- =========================
    -- Market
    -- =========================

    CASE

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(LTRIM(RTRIM(Market)), ' ', ''),
                    CHAR(9), ''
                ),
                '-', ''
            )
        ) IN ('latam', 'latinamerica')
            THEN 'LATAM'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Market)), ' ', '')
        ) IN ('europe', 'eu')
            THEN 'Europe'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Market)), ' ', '')
        ) IN ('pacificasia', 'asiapacific', 'apac','Asia-Pacific')
            THEN 'Pacific Asia'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    REPLACE(LTRIM(RTRIM(Market)), ' ', ''),
                    '-', ''
                ),
                '.', ''
            )
        ) IN (
            'usca',
            'uscanada',
            'usandcanada',
            'us&canada',
            'uscanada'
        )
            THEN 'US & CA'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Market)), ' ', '')
        ) IN ('africa', 'afr')
            THEN 'Africa'

        ELSE LTRIM(RTRIM(Market))

    END AS Market,


    -- =========================
    -- Order Region
    -- =========================

    CASE

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'centralamerica'
            THEN 'Central America'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'westerneurope'
            THEN 'Western Europe'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southamerica'
            THEN 'South America'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'oceania'
            THEN 'Oceania'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'northerneurope'
            THEN 'Northern Europe'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southeastasia'
            THEN 'Southeast Asia'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southerneurope'
            THEN 'Southern Europe'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'caribbean'
            THEN 'Caribbean'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'westofusa'
            THEN 'West of USA'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southasia'
            THEN 'South Asia'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'easternasia'
            THEN 'Eastern Asia'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'eastofusa'
            THEN 'East of USA'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'westasia'
            THEN 'West Asia'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'uscenter'
            THEN 'US Center'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southofusa'
            THEN 'South of USA'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'easterneurope'
            THEN 'Eastern Europe'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'westafrica'
            THEN 'West Africa'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'northafrica'
            THEN 'North Africa'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'eastafrica'
            THEN 'East Africa'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'centralafrica'
            THEN 'Central Africa'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'southernafrica'
            THEN 'Southern Africa'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'centralasia'
            THEN 'Central Asia'

        WHEN LOWER(REPLACE(LTRIM(RTRIM(Order_Region)), ' ', ''))
            = 'canada'
            THEN 'Canada'

        ELSE LTRIM(RTRIM(Order_Region))

    END AS Order_Region,


    -- =========================
    -- Order State
    -- =========================

    UPPER(
        LEFT(
            LOWER(
                REPLACE(
                    REPLACE(
                        LTRIM(RTRIM(Order_State)),
                        '  ', ' '
                    ),
                    '  ', ' '
                )
            ),
            1
        )
    )
    +
    SUBSTRING(
        LOWER(
            REPLACE(
                REPLACE(
                    LTRIM(RTRIM(Order_State)),
                    '  ', ' '
                ),
                '  ', ' '
            )
        ),
        2,
        LEN(
            LOWER(
                REPLACE(
                    REPLACE(
                        LTRIM(RTRIM(Order_State)),
                        '  ', ' '
                    ),
                    '  ', ' '
                )
            )
        )
    ) AS Order_State,


    -- =========================
    -- Order Status
    -- =========================

    CASE

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'complete'
            THEN 'Complete'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'PENDING_PAYMENT'
            THEN 'Pending Payment'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'processing'
            THEN 'Processing'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'pending'
            THEN 'Pending'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'closed'
            THEN 'Closed'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'ON_HOLD'
            THEN 'On Hold'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'SUSPECTED_FRAUD'
            THEN 'Suspected Fraud'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) IN ('canceled', 'cancelled')
            THEN 'Canceled'

        WHEN LOWER(
            REPLACE(LTRIM(RTRIM(Order_Status)), ' ', '')
        ) = 'PAYMENT_REVIEW'
            THEN 'Payment Review'

        ELSE LTRIM(RTRIM(Order_Status))

    END AS Order_Status,


    -- =========================
    -- Zipcode
    -- =========================

    TRY_CAST(
        NULLIF(LTRIM(RTRIM(Order_Zipcode)), '')
        AS INT
    ) AS Order_Zipcode,


    -- =========================
    -- Dates
    -- =========================

    TRY_CAST(order_date_DateOrders AS DATETIME) AS order_date_DateOrders,

    TRY_CAST(
        shipping_date_DateOrders AS DATETIME) AS shipping_date_DateOrders,


    -- =========================
    -- Shipping Mode
    -- =========================

    CASE

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    LTRIM(RTRIM(Shipping_Mode)),
                    ' ', ''
                ),
                '-', ''
            )
        ) IN ('standardclass', 'standard', 'stdclass')
            THEN 'Standard Class'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    LTRIM(RTRIM(Shipping_Mode)),
                    ' ', ''
                ),
                '-', ''
            )
        ) IN ('secondclass', '2ndclass')
            THEN 'Second Class'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    LTRIM(RTRIM(Shipping_Mode)),
                    ' ', ''
                ),
                '-', ''
            )
        ) IN ('firstclass', '1stclass')
            THEN 'First Class'

        WHEN LOWER(
            REPLACE(
                REPLACE(
                    LTRIM(RTRIM(Shipping_Mode)),
                    ' ', ''
                ),
                '-', ''
            )
        ) = 'sameday'
            THEN 'Same Day'

        ELSE LTRIM(RTRIM(Shipping_Mode))

    END AS Shipping_Mode,


    -- =========================
    -- Financial / Quantity
    -- =========================

    TRY_CAST(
        Order_Item_Discount AS DECIMAL(18,6)) AS Order_Item_Discount,

    TRY_CAST(Order_Item_Profit_Ratio AS DECIMAL(18,6)) AS Order_Item_Profit_Ratio,

    TRY_CAST(Order_Item_Quantity AS INT) AS Order_Item_Quantity,

    TRY_CAST(Order_Item_Total AS DECIMAL(18,6)) AS Order_Item_Total,


    -- =========================
    -- Salesman
    -- =========================

    TRY_CAST(salesman_id AS INT) AS salesman_id


INTO Silver.Orders

FROM Bronze.Orders;

----Fast check --


SELECT * FROM Silver.Orders

SELECT
    [Type],
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY [Type]
ORDER BY Row_Count DESC;

SELECT
    Shipping_Mode,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Shipping_Mode
ORDER BY Row_Count DESC;

SELECT
    Delivery_Status,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Delivery_Status
ORDER BY Row_Count DESC;


SELECT
    Market,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Market
ORDER BY Row_Count DESC;

SELECT
    Order_Region,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Order_Region
ORDER BY Row_Count DESC;


SELECT
    Order_State,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Order_State
ORDER BY Row_Count DESC;

SELECT
    Order_Status,
    COUNT(*) AS Row_Count
FROM Silver.Orders
GROUP BY Order_Status
ORDER BY Row_Count DESC;
