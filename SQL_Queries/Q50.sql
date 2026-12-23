-- Q50. Give the commands to create our sample tables (salesmen, customer, orders) with all the necessary constraints like PRIMARY KEY, NOT NULL, UNIQUE, FOREIGN KEY.

CREATE TABLE Salesman (
    SNUM       INT PRIMARY KEY,
    SNAME      VARCHAR(15) NOT NULL UNIQUE,
    CITY       VARCHAR(15),
    COMMISSION INT NOT NULL
);

CREATE TABLE Customer (
    CNUM   INT PRIMARY KEY,
    CNAME  VARCHAR(15) NOT NULL,
    CITY   VARCHAR(15) NOT NULL,
    RATING INT,
    SNUM   INT,
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);

CREATE TABLE Orders (
    ONUM   INT PRIMARY KEY,
    AMOUNT DECIMAL(10,2) NOT NULL,
    ODATE  DATE NOT NULL,
    CNUM   INT,
    SNUM   INT,
    FOREIGN KEY (CNUM) REFERENCES Customer (CNUM),
    FOREIGN KEY (SNUM) REFERENCES Salesman (SNUM)
);
