USE CashOrderDB;
GO
CREATE TABLE dbo.Client(
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
	Surname NVARCHAR(20) NOT NULL,
	Name NVARCHAR(15) NOT NULL,
	MiddleName NVARCHAR(15)NULL,
	DoB DATE NOT NULL,
    [Address] NVARCHAR(255) NOT NULL,
    Phone NVARCHAR(11) NOT NULL,
    Email NVARCHAR(50) NOT NULL
)

CREATE TABLE dbo.Type_of_document (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(15) NOT NULL,
    [Country-code] NVARCHAR(15) NOT NULL
);

CREATE TABLE dbo.Type_subvision (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(15) NOT NULL,
    Code NVARCHAR(10) NOT NULL
);

CREATE TABLE dbo.Subvision (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Code_sobvision NVARCHAR(10) NOT NULL,
    Name NVARCHAR(20) NOT NULL,
    Type_subvision INT NOT NULL,
    City NVARCHAR(15) NOT NULL,
    [Address] NVARCHAR(80) NOT NULL,
    Open_time TIME NOT NULL,
    Close_time TIME NOT NULL,
    Phone NVARCHAR(11) NOT NULL,
    Active BIT NOT NULL,

    CONSTRAINT FK_Subvision_Type_subvision
        FOREIGN KEY (Type_subvision) REFERENCES dbo.Type_subvision(id)
);

CREATE TABLE dbo.Employees (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Subdivision_id INT NOT NULL,
    Surname NVARCHAR(20) NOT NULL,
    Name NVARCHAR(15) NOT NULL,
    MiddleName NVARCHAR(15) NULL,
    Position NVARCHAR(15) NOT NULL,
    Phone NVARCHAR(11) NOT NULL,
    Email NVARCHAR(30) NOT NULL,
    Hiring_date DATE NOT NULL,
    Active BIT NOT NULL,
    created_at DATETIME2 NOT NULL,

    CONSTRAINT FK_Employees_Subvision
        FOREIGN KEY (Subdivision_id) REFERENCES dbo.Subvision(id)
);

CREATE TABLE dbo.Client_account (
    id BIGINT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Client_id INT NOT NULL,
    Number BIGINT NOT NULL,
    Type NVARCHAR(15) NOT NULL,
    Valuta CHAR(3) NOT NULL,
    Status NVARCHAR(20) NOT NULL,
    [Opening-date] DATE NOT NULL,
    Created_at DATETIME2 NOT NULL,

    CONSTRAINT FK_Client_account_Client
        FOREIGN KEY (Client_id) REFERENCES dbo.Client(id)
);

CREATE TABLE dbo.Client_documents (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Client_id INT NOT NULL,
    Type_of_document_id INT NOT NULL,
    Number NVARCHAR(4) NOT NULL,
    Series NVARCHAR(6) NOT NULL,
    Issued_by NVARCHAR(20) NOT NULL,
    Issue_date DATE NOT NULL,
    Validity_period DATE NOT NULL,
    Active BIT NOT NULL,
    Created_at DATETIME2 NOT NULL,

    CONSTRAINT FK_Client_documents_Client
        FOREIGN KEY (Client_id) REFERENCES dbo.Client(id),

    CONSTRAINT FK_Client_documents_Type
        FOREIGN KEY (Type_of_document_id) REFERENCES dbo.Type_of_document(id)
);

CREATE TABLE dbo.Company_collectors (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Name NVARCHAR(15) NOT NULL,
    Contract_number NVARCHAR(10) NOT NULL,
    Phone NVARCHAR(11) NOT NULL,
    Email NVARCHAR(25) NOT NULL,
    Active BIT NOT NULL
);

CREATE TABLE dbo.Collector_pasport (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Number NVARCHAR(4) NOT NULL,
    Series NVARCHAR(6) NOT NULL,
    Issued_by NVARCHAR(20) NOT NULL,
    Issued_date DATE NOT NULL,
    Validity_period DATE NOT NULL,
    Active BIT NOT NULL
);

CREATE TABLE dbo.Collector (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Surname NVARCHAR(20) NOT NULL,
    Name NVARCHAR(15) NOT NULL,
    MiddleName NVARCHAR(15) NULL,
    Passport_id INT NOT NULL,
    Phone NVARCHAR(11) NOT NULL,
    Admitted BIT NOT NULL,
    Admitted_date DATE NOT NULL,
    Photo NVARCHAR(150) NOT NULL,
    Company_id INT NOT NULL,

    CONSTRAINT FK_Collector_Passport
        FOREIGN KEY (Passport_id) REFERENCES dbo.Collector_pasport(id),

    CONSTRAINT FK_Collector_Company
        FOREIGN KEY (Company_id) REFERENCES dbo.Company_collectors(id)
);

CREATE TABLE dbo.Cash_order (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Number_of_order NVARCHAR(10) NOT NULL,
    Client_id INT NOT NULL,
    Subvision_id INT NOT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    Valuta CHAR(3) NOT NULL,
    Issue_code NVARCHAR(10) NOT NULL,
    Expires_at DATETIME2 NOT NULL,
    Comment NVARCHAR(MAX) NULL,
    Created_at DATETIME2 NOT NULL,
    Employess_id INT NULL,
    Client_account_id BIGINT NOT NULL,

    CONSTRAINT FK_Cash_order_Client
        FOREIGN KEY (Client_id) REFERENCES dbo.Client(id),

    CONSTRAINT FK_Cash_order_Subvision
        FOREIGN KEY (Subvision_id) REFERENCES dbo.Subvision(id),

    CONSTRAINT FK_Cash_order_Employee
        FOREIGN KEY (Employess_id) REFERENCES dbo.Employees(id),

    CONSTRAINT FK_Cash_order_Client_account
        FOREIGN KEY (Client_account_id) REFERENCES dbo.Client_account(id)
);

CREATE TABLE dbo.Auto_collector (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Company_collectors_id INT NOT NULL,
    Number NVARCHAR(10) NOT NULL,
    Model NVARCHAR(20) NOT NULL,
    Year_of_manufacture INT NOT NULL,
    Good_condition BIT NOT NULL,

    CONSTRAINT FK_Auto_collector_Company
        FOREIGN KEY (Company_collectors_id) REFERENCES dbo.Company_collectors(id)
);

CREATE TABLE dbo.Cash_delivery (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Cash_order_id INT NOT NULL,
    Collector_id INT NOT NULL,
    Auto_id INT NOT NULL,
    Amount BIGINT NOT NULL,

    CONSTRAINT FK_Cash_delivery_Order
        FOREIGN KEY (Cash_order_id) REFERENCES dbo.Cash_order(id),

    CONSTRAINT FK_Cash_delivery_Collector
        FOREIGN KEY (Collector_id) REFERENCES dbo.Collector(id),

    CONSTRAINT FK_Cash_delivery_Auto
        FOREIGN KEY (Auto_id) REFERENCES dbo.Auto_collector(id)
);

CREATE TABLE dbo.Order_statuses (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Cash_order_id INT NOT NULL,
    Status NVARCHAR(15) NOT NULL,
    Installed_in DATETIME2 NOT NULL,
    Installed_by INT NOT NULL,
    Comment NVARCHAR(MAX) NULL,

    CONSTRAINT FK_Order_statuses_Order
        FOREIGN KEY (Cash_order_id) REFERENCES dbo.Cash_order(id),

    CONSTRAINT FK_Order_statuses_Employee
        FOREIGN KEY (Installed_by) REFERENCES dbo.Employees(id)
);

CREATE TABLE dbo.Reservation_of_funds (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Cash_order_id INT NOT NULL,
    Client_account_id BIGINT NOT NULL,
    Created_at DATETIME2 NOT NULL,

    CONSTRAINT FK_Reservation_Order
        FOREIGN KEY (Cash_order_id) REFERENCES dbo.Cash_order(id),

    CONSTRAINT FK_Reservation_Account
        FOREIGN KEY (Client_account_id) REFERENCES dbo.Client_account(id)
);

CREATE TABLE dbo.Reservation_of_funds_history (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Status NVARCHAR(15) NOT NULL,
    Set_at DATETIME2 NOT NULL,
    Comment NVARCHAR(MAX) NULL,
    Reservation_id INT NOT NULL,

    CONSTRAINT FK_Reservation_history
        FOREIGN KEY (Reservation_id) REFERENCES dbo.Reservation_of_funds(id)
);

CREATE TABLE dbo.Notifications (
    id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    Client_id INT NULL,
    Notification_Type NVARCHAR(15) NOT NULL,
    Header NVARCHAR(15) NOT NULL,
    [Text] NVARCHAR(MAX) NOT NULL,
    Created_at DATETIME2 NOT NULL,
    Order_id INT NOT NULL,
    Employee_id INT NULL,
    Target_type TINYINT NOT NULL,
    Status NVARCHAR(15) NOT NULL,
    Sent_at DATETIME2 NULL,

    CONSTRAINT FK_Notifications_Client
        FOREIGN KEY (Client_id) REFERENCES dbo.Client(id),

    CONSTRAINT FK_Notifications_Employee
        FOREIGN KEY (Employee_id) REFERENCES dbo.Employees(id),

    CONSTRAINT FK_Notifications_Order
        FOREIGN KEY (Order_id) REFERENCES dbo.Cash_order(id)
);

