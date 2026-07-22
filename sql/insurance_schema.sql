-- Travelers Classroom Challenge: Renters Insurance Retention
-- Academic schema reconstructed from the submitted ERD and project documentation.
-- MySQL 8.0+

CREATE DATABASE IF NOT EXISTS travelers_retention;
USE travelers_retention;

CREATE TABLE CUSTOMER (
    CustomerID       VARCHAR(10)  NOT NULL,
    FirstName        VARCHAR(50)  NOT NULL,
    LastName         VARCHAR(50)  NOT NULL,
    Age              SMALLINT     NOT NULL,
    IncomeLevel      VARCHAR(30)  NOT NULL,
    JobSecurity      TINYINT      NOT NULL,
    StreetDesc       VARCHAR(120),
    CityName         VARCHAR(60),
    StateCode        CHAR(2),
    PostalCode       VARCHAR(10),
    Country          VARCHAR(50)  NOT NULL DEFAULT 'USA',
    CONSTRAINT PK_CUSTOMER PRIMARY KEY (CustomerID),
    CONSTRAINT CK_CUSTOMER_AGE CHECK (Age >= 18),
    CONSTRAINT CK_CUSTOMER_JOB_SECURITY CHECK (JobSecurity BETWEEN 1 AND 10)
);

CREATE TABLE AGENT (
    AgentID           VARCHAR(10) NOT NULL,
    FirstName         VARCHAR(50) NOT NULL,
    LastName          VARCHAR(50) NOT NULL,
    Department        VARCHAR(80) NOT NULL,
    CONSTRAINT PK_AGENT PRIMARY KEY (AgentID)
);

CREATE TABLE POLICY (
    PolicyID          VARCHAR(10)   NOT NULL,
    PolicyStartDate   DATE          NOT NULL,
    PolicyEndDate     DATE,
    PremiumAmount     DECIMAL(10,2) NOT NULL,
    CoverageAmount    DECIMAL(12,2) NOT NULL,
    Status            VARCHAR(30)   NOT NULL,
    CustomerStatus    VARCHAR(20)   NOT NULL,
    CancellationReason VARCHAR(100),
    CustomerID        VARCHAR(10)   NOT NULL,
    CONSTRAINT PK_POLICY PRIMARY KEY (PolicyID),
    CONSTRAINT FK_POLICY_CUSTOMER FOREIGN KEY (CustomerID)
        REFERENCES CUSTOMER (CustomerID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT CK_POLICY_PREMIUM CHECK (PremiumAmount >= 0),
    CONSTRAINT CK_POLICY_COVERAGE CHECK (CoverageAmount >= 0),
    CONSTRAINT CK_POLICY_DATES CHECK (
        PolicyEndDate IS NULL OR PolicyEndDate >= PolicyStartDate
    ),
    CONSTRAINT CK_POLICY_CUSTOMER_STATUS CHECK (
        CustomerStatus IN ('Active', 'Pending', 'Cancelled', 'Expired')
    )
);

CREATE TABLE RENTAL_PROPERTY (
    PropertyID        VARCHAR(10)   NOT NULL,
    PropertyAddress   VARCHAR(150)  NOT NULL,
    PropertyType      VARCHAR(40)   NOT NULL,
    MonthlyRent       DECIMAL(10,2),
    LeaseStartDate    DATE          NOT NULL,
    LeaseEndDate      DATE          NOT NULL,
    CityName          VARCHAR(60),
    StateCode         CHAR(2),
    PostalCode        VARCHAR(10),
    CONSTRAINT PK_RENTAL_PROPERTY PRIMARY KEY (PropertyID),
    CONSTRAINT CK_RENTAL_PROPERTY_RENT CHECK (MonthlyRent IS NULL OR MonthlyRent >= 0),
    CONSTRAINT CK_RENTAL_PROPERTY_DATES CHECK (LeaseEndDate >= LeaseStartDate)
);

CREATE TABLE POLICY_PROPERTY (
    PolicyPropertyID  BIGINT       NOT NULL AUTO_INCREMENT,
    PolicyID          VARCHAR(10)  NOT NULL,
    PropertyID        VARCHAR(10)  NOT NULL,
    CoverageStartDate DATE         NOT NULL,
    CoverageEndDate   DATE,
    CONSTRAINT PK_POLICY_PROPERTY PRIMARY KEY (PolicyPropertyID),
    CONSTRAINT UQ_POLICY_PROPERTY UNIQUE (PolicyID, PropertyID, CoverageStartDate),
    CONSTRAINT FK_POLICY_PROPERTY_POLICY FOREIGN KEY (PolicyID)
        REFERENCES POLICY (PolicyID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT FK_POLICY_PROPERTY_PROPERTY FOREIGN KEY (PropertyID)
        REFERENCES RENTAL_PROPERTY (PropertyID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT CK_POLICY_PROPERTY_DATES CHECK (
        CoverageEndDate IS NULL OR CoverageEndDate >= CoverageStartDate
    )
);

CREATE TABLE RENEWAL (
    RenewalID           VARCHAR(10)  NOT NULL,
    RenewalDate         DATE         NOT NULL,
    RenewalStatus       VARCHAR(30)  NOT NULL,
    PremiumChangePercent DECIMAL(7,2),
    PolicyID            VARCHAR(10)  NOT NULL,
    CONSTRAINT PK_RENEWAL PRIMARY KEY (RenewalID),
    CONSTRAINT FK_RENEWAL_POLICY FOREIGN KEY (PolicyID)
        REFERENCES POLICY (PolicyID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

CREATE TABLE PAYMENT (
    PaymentID         VARCHAR(10)   NOT NULL,
    PaymentDate       DATE          NOT NULL,
    PaymentAmount     DECIMAL(10,2) NOT NULL,
    PaymentStatus     VARCHAR(30)   NOT NULL,
    PaymentMethod     VARCHAR(40),
    PolicyID          VARCHAR(10)   NOT NULL,
    CONSTRAINT PK_PAYMENT PRIMARY KEY (PaymentID),
    CONSTRAINT FK_PAYMENT_POLICY FOREIGN KEY (PolicyID)
        REFERENCES POLICY (PolicyID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT CK_PAYMENT_AMOUNT CHECK (PaymentAmount >= 0)
);

CREATE TABLE CLAIM (
    ClaimID           VARCHAR(10)   NOT NULL,
    ClaimDate         DATE          NOT NULL,
    ClaimAmount       DECIMAL(12,2) NOT NULL,
    ClaimStatus       VARCHAR(30)   NOT NULL,
    ResolutionTime    INT,
    PolicyID          VARCHAR(10)   NOT NULL,
    CONSTRAINT PK_CLAIM PRIMARY KEY (ClaimID),
    CONSTRAINT FK_CLAIM_POLICY FOREIGN KEY (PolicyID)
        REFERENCES POLICY (PolicyID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT CK_CLAIM_AMOUNT CHECK (ClaimAmount >= 0),
    CONSTRAINT CK_CLAIM_RESOLUTION CHECK (ResolutionTime IS NULL OR ResolutionTime >= 0)
);

CREATE TABLE DATA_TRAFFIC (
    SessionID         VARCHAR(15) NOT NULL,
    AppOrWebsite      VARCHAR(20) NOT NULL,
    TimeSpent         INT,
    DateTimeAccess    DATETIME,
    CustomerID        VARCHAR(10) NOT NULL,
    CONSTRAINT PK_DATA_TRAFFIC PRIMARY KEY (SessionID),
    CONSTRAINT FK_DATA_TRAFFIC_CUSTOMER FOREIGN KEY (CustomerID)
        REFERENCES CUSTOMER (CustomerID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT CK_DATA_TRAFFIC_TIME CHECK (TimeSpent IS NULL OR TimeSpent >= 0)
);

CREATE TABLE CUSTOMER_SERVICE (
    ServiceID         VARCHAR(10) NOT NULL,
    ServiceType       VARCHAR(60) NOT NULL,
    Channel           VARCHAR(30) NOT NULL,
    SatisfactionScore TINYINT     NOT NULL,
    AgentID           VARCHAR(10) NOT NULL,
    CustomerID        VARCHAR(10) NOT NULL,
    CONSTRAINT PK_CUSTOMER_SERVICE PRIMARY KEY (ServiceID),
    CONSTRAINT FK_CUSTOMER_SERVICE_AGENT FOREIGN KEY (AgentID)
        REFERENCES AGENT (AgentID)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT FK_CUSTOMER_SERVICE_CUSTOMER FOREIGN KEY (CustomerID)
        REFERENCES CUSTOMER (CustomerID)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT CK_CUSTOMER_SERVICE_SATISFACTION CHECK (SatisfactionScore BETWEEN 1 AND 5)
);

CREATE INDEX IX_POLICY_CUSTOMER_STATUS ON POLICY (CustomerStatus);
CREATE INDEX IX_POLICY_CUSTOMER ON POLICY (CustomerID);
CREATE INDEX IX_CLAIM_POLICY ON CLAIM (PolicyID);
CREATE INDEX IX_PAYMENT_POLICY ON PAYMENT (PolicyID);
CREATE INDEX IX_RENEWAL_POLICY ON RENEWAL (PolicyID);
CREATE INDEX IX_SERVICE_CUSTOMER ON CUSTOMER_SERVICE (CustomerID);
