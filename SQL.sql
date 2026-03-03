BEGIN
  CREATE DATABASE J6Ass;
END
GO
USE J6Ass;
GO

-- Customers
CREATE TABLE dbo.Customers (
  Username   VARCHAR(50)  NOT NULL PRIMARY KEY,
  Password   VARCHAR(200) NOT NULL,
  Fullname   NVARCHAR(100) NOT NULL,
  Email      VARCHAR(100) NULL,
  Photo      VARCHAR(200) NULL,
  Activated  BIT NOT NULL DEFAULT(1),
  Admin      BIT NOT NULL DEFAULT(0)
);
GO

-- Categories
CREATE TABLE dbo.Categories (
  Id   VARCHAR(20)  NOT NULL PRIMARY KEY,
  Name NVARCHAR(50) NOT NULL
);
GO


-- Products
CREATE TABLE dbo.Products (
  Id         INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  Name       NVARCHAR(200) NOT NULL,
  Image      VARCHAR(200) NULL,
  Price      DECIMAL(18,2) NOT NULL DEFAULT(0),
  CreateDate DATETIME NOT NULL DEFAULT(GETDATE()),
  Available  BIT NOT NULL DEFAULT(1),
  CategoryId VARCHAR(20) NOT NULL,
  CONSTRAINT FK_Products_Categories
    FOREIGN KEY(CategoryId) REFERENCES dbo.Categories(Id)
);
GO

-- Orders
CREATE TABLE dbo.Orders (
  Id         BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  Username VARCHAR(50) NOT NULL,
  CreateDate DATETIME NOT NULL DEFAULT(GETDATE()),
  Address    NVARCHAR(200) NULL,
  Status     INT NOT NULL DEFAULT(0),
  CONSTRAINT FK_Orders_Customers
    FOREIGN KEY(Username) REFERENCES dbo.Customers(Username)
);
GO

-- OrderDetails
CREATE TABLE dbo.OrderDetails (
  Id        BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
  OrderId   BIGINT NOT NULL,
  ProductId INT NOT NULL,
  Price     DECIMAL(18,2) NOT NULL DEFAULT(0),
  Quantity  INT NOT NULL DEFAULT(1),
  CONSTRAINT FK_OrderDetails_Orders
    FOREIGN KEY(OrderId) REFERENCES dbo.Orders(Id),
  CONSTRAINT FK_OrderDetails_Products
    FOREIGN KEY(ProductId) REFERENCES dbo.Products(Id)
);
GO
