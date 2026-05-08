USE NFSDB;

CREATE TABLE Emp
(
    EmpID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Department VARCHAR(50),
    Salary INT
);

INSERT INTO Emp VALUES
(1,'John','Doe','IT',50000),
(2,'Jane','Smith','HR',60000),
(3,'Amit','Sharma','IT',80000),
(4,'Sara','Khan','Finance',75000);

SELECT * FROM Emp;


-- Scalar Function for Full Name
CREATE FUNCTION dbo.GETFULLNAME
(
    @FirstName VARCHAR(50),
    @LastName VARCHAR(50)
)
RETURNS VARCHAR(100)
AS
BEGIN
    RETURN @FirstName + ' ' + @LastName;
END;


-- Calling Full Name Function
SELECT dbo.GETFULLNAME(FirstName, LastName) AS FullName,
Department,
Salary
FROM Emp;


-- Bonus Calculation Function
CREATE FUNCTION dbo.CalculateBonus(@Salary INT)
RETURNS INT
AS
BEGIN
    RETURN @Salary * 10 / 100;
END;


-- Calling Bonus Function
SELECT FirstName,
Salary,
dbo.CalculateBonus(Salary) AS Bonus
FROM Emp;


-- Inline TVF Function
CREATE FUNCTION dbo.GetEmployeebyDept(@Dept VARCHAR(50))
RETURNS TABLE
AS
RETURN
(
    SELECT EmpID,
           FirstName,
           LastName,
           Department,
           Salary
    FROM Emp
    WHERE Department = @Dept
);


-- Calling TVF
SELECT * FROM dbo.GetEmployeebyDept('HR');

SELECT * FROM dbo.GetEmployeebyDept('IT');


-- Annual Salary Function
CREATE FUNCTION dbo.GetAnnualSalary(@Salary INT)
RETURNS INT
AS
BEGIN
    RETURN @Salary * 12;
END;


-- Calling Annual Salary Function
SELECT FirstName,
Salary,
dbo.GetAnnualSalary(Salary) AS AnnualSalary
FROM Emp;


-- Function to Return Employees Based on Salary
CREATE FUNCTION dbo.GetEmployeeBySalary(@Amount INT)
RETURNS TABLE
AS
RETURN
(
    SELECT FirstName,
           LastName,
           Salary
    FROM Emp
    WHERE Salary > @Amount
);


-- Calling Salary Function
SELECT * FROM dbo.GetEmployeeBySalary(60000);


-- Department Wise Bonus Function
CREATE FUNCTION dbo.CalculateDepartmentBonus
(
    @Department VARCHAR(50),
    @Salary INT
)
RETURNS INT
AS
BEGIN

    DECLARE @Bonus INT;

    IF @Department = 'IT'
        SET @Bonus = @Salary * 15 / 100;

    ELSE IF @Department = 'HR'
        SET @Bonus = @Salary * 12 / 100;

    ELSE
        SET @Bonus = @Salary * 10 / 100;

    RETURN @Bonus;

END;


-- Calling Department Bonus Function
SELECT FirstName,
Department,
Salary,
dbo.CalculateDepartmentBonus(Department, Salary) AS Bonus
FROM Emp;