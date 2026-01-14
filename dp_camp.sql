-- DP-Camp implementation script (T-SQL)

IF OBJECT_ID('dbo.DpRecords', 'U') IS NOT NULL
BEGIN
    DROP TABLE dbo.DpRecords;
END;
GO

CREATE TABLE dbo.DpRecords (
    RecordId INT IDENTITY(1,1) PRIMARY KEY,
    DpCamp NVARCHAR(100) NOT NULL,
    ArrivalDate DATE NOT NULL,
    DepartureDate DATE NULL,
    DPFirstName NVARCHAR(100) NOT NULL,
    DPLastName NVARCHAR(100) NOT NULL,
    Gender NVARCHAR(10) NOT NULL,
    DateOfBirth DATE NOT NULL,
    AddressLine NVARCHAR(200) NOT NULL,
    City NVARCHAR(100) NOT NULL,
    Country NVARCHAR(100) NOT NULL,
    Zip NVARCHAR(20) NOT NULL,
    DateDied DATE NULL,
    Cemetery NVARCHAR(200) NULL,
    BirthPlace NVARCHAR(100) NOT NULL,
    MotherFirstName NVARCHAR(100) NOT NULL,
    MotherLastName NVARCHAR(100) NOT NULL,
    MotherMaidenName NVARCHAR(100) NULL,
    FatherFirstName NVARCHAR(100) NOT NULL,
    FatherLastName NVARCHAR(100) NOT NULL,
    MotherDateOfBirth DATE NULL,
    FatherDateOfBirth DATE NULL,
    MotherAddress NVARCHAR(250) NULL,
    FatherAddress NVARCHAR(250) NULL,
    -- Derived fields
    BunkNumber AS (
        CASE
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 0 AND 10 THEN 1
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 11 AND 20 THEN 2
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 21 AND 30 THEN 3
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 31 AND 40 THEN 4
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 41 AND 50 THEN 5
            WHEN (1947 - YEAR(DateOfBirth)) BETWEEN 51 AND 60 THEN 6
            ELSE 7
        END
    ),
    RegistrationNumber AS (
        CONCAT(
            DPFirstName, DPLastName, YEAR(DateOfBirth), LEFT(DpCamp, 3)
        )
    )
);
GO

INSERT INTO dbo.DpRecords (
    DpCamp,
    ArrivalDate,
    DepartureDate,
    DPFirstName,
    DPLastName,
    Gender,
    DateOfBirth,
    AddressLine,
    City,
    Country,
    Zip,
    DateDied,
    Cemetery,
    BirthPlace,
    MotherFirstName,
    MotherLastName,
    MotherMaidenName,
    FatherFirstName,
    FatherLastName,
    MotherDateOfBirth,
    FatherDateOfBirth,
    MotherAddress,
    FatherAddress
)
VALUES
('Deggendorf', '1946-12-15', NULL, 'Malka', 'Sandor', 'Female', '1930-02-18', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Shaindel', 'Sandor', 'Weisz', 'Leo', 'Sandor', '1910-01-19', '1911-07-13', 'Szabó Miklós u. 72 Szombathely Hungary 9700', 'Szabó Miklós u. 72 Szombathely Hungary 9700'),
('Cremona', '1946-07-09', '1946-09-09', 'Samuel', 'Glucksmann', 'Male', '1923-08-09', 'Bem József u. 27', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Chana', 'Glucksmann', 'Stern', 'Simon', 'Glucksmann', '1888-08-09', '1886-12-25', 'Bem József u. 27 Szombathely Hungary 9700', 'Bem József u. 27 Szombathely Hungary 9700'),
('Deggendorf', '1946-11-21', '1947-02-13', 'Herschl', 'Silberstein', 'Male', '1901-12-16', 'Bulevardul Constantin Brâncoveanu 63', 'Timișoara', 'Romania', '300425', NULL, NULL, 'Timișoara', 'Gittel', 'Silberstein', 'Rosenberg', 'Isidor', 'Silberstein', '1868-07-04', '1869-03-01', 'Bulevardul Constantin Brâncoveanu 63 Timișoara Romania 300425', 'Bulevardul Constantin Brâncoveanu 63 Timișoara Romania 300425'),
('Bergen-Belsen', '1946-05-01', '1946-07-05', 'Leo', 'Sandor', 'Male', '1911-07-13', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Sima', 'Sandor', 'Hoffman', 'Herman', 'Sandor', '1879-05-09', '1876-02-18', 'Szabó Miklós u. 75 Szombathely Hungary 9700', 'Szabó Miklós u. 75 Szombathely Hungary 9700'),
('Neu Freimann', '1946-05-19', '1946-08-12', 'Esther', 'Burstein', 'Female', '1930-09-08', 'Hajnóczy u. 25', 'Szeged', 'Hungary', '6722', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Hajnóczy u. 25 Szeged Hungary 6722', 'Hajnóczy u. 25 Szeged Hungary 6722'),
('Cinecittà', '1946-09-09', '1947-01-11', 'Samuel', 'Glucksmann', 'Male', '1923-08-09', 'Bem József u. 27', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Chana', 'Glucksmann', 'Stern', 'Simon', 'Glucksmann', '1888-08-09', '1886-12-25', 'Bem József u. 27 Szombathely Hungary 9700', 'Bem József u. 27 Szombathely Hungary 9700'),
('Cinecittà', '1946-07-10', '1946-12-12', 'Leo', 'Sandor', 'Male', '1911-07-13', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Sima', 'Sandor', 'Hoffman', 'Herman', 'Sandor', '1879-05-09', '1876-02-18', 'Szabó Miklós u. 75 Szombathely Hungary 9700', 'Szabó Miklós u. 75 Szombathely Hungary 9700'),
('Babenhausen', '1946-12-01', NULL, 'Jacob', 'Gombos', 'Male', '1928-09-09', 'Wólczańska 39', 'Łódź', 'Poland', '90-608', NULL, NULL, 'Łódź', 'Rivka', 'Gombos', 'Haas', 'Jozsef', 'Gombos', '1908-07-24', '1906-05-12', 'Wólczańska 45 Łódź Poland 90-608', 'Wólczańska 45 Łódź Poland 90-608'),
('Cremona', '1946-12-12', NULL, 'Leo', 'Sandor', 'Male', '1911-07-13', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Sima', 'Sandor', 'Hoffman', 'Herman', 'Sandor', '1879-05-09', '1876-02-18', 'Szabó Miklós u. 75 Szombathely Hungary 9700', 'Szabó Miklós u. 75 Szombathely Hungary 9700'),
('Babenhausen', '1946-03-18', '1946-07-15', 'Faiga', 'Scharfstein', 'Female', '1927-08-13', 'Erich-Weinert-Straße 13', 'Leipzig', 'Germany', '04105', NULL, NULL, 'Leipzig', 'Shaindel', 'Scharfstein', 'Markus', 'Jozsef', 'Scharfstein', '1903-04-27', '1901-11-19', 'Erich-Weinert-Straße 13 Leipzig Germany 04105', 'Erich-Weinert-Straße 13 Leipzig Germany 04105'),
('Bergen-Belsen', '1947-01-30', NULL, 'Samuel', 'Glucksmann', 'Male', '1923-08-09', 'Bem József u. 27', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Chana', 'Glucksmann', 'Stern', 'Simon', 'Glucksmann', '1888-08-09', '1886-12-25', 'Bem József u. 27 Szombathely Hungary 9700', 'Bem József u. 27 Szombathely Hungary 9700'),
('Cremona', '1947-02-15', NULL, 'Herschl', 'Silblelrstein', 'Male', '1901-12-16', 'Bulevardul Constantin Brâncoveanu 63', 'Timișoara', 'Romania', '300425', NULL, NULL, 'Timișoara', 'Gittel', 'Silberstein', 'Rosenberg', 'Isidor', 'Silberstein', '1868-07-04', '1869-03-01', 'Bulevardul Constantin Brâncoveanu 63 Timișoara Romania 300425', 'Bulevardul Constantin Brâncoveanu 63 Timișoara Romania 300425'),
('Bergen-Belsen', '1943-03-14', NULL, 'Raizel', 'Sandor', 'Female', '1921-05-17', 'Ada u. 2c', 'Budapest', 'Hungary', '1125', NULL, NULL, 'Budapest', 'Mirel', 'Sandor', 'Krecs', 'Herman', 'Sandor', '1885-02-08', '1890-04-15', 'Ada u. 2c Budapest Hungary 1125', 'Ada u. 2c Budapest Hungary 1125'),
('Wetzlar', '1946-11-18', '1946-12-01', 'Jacob', 'Gombos', 'Male', '1928-09-09', 'Wólczańska 39', 'Łódź', 'Poland', '90-608', NULL, NULL, 'Łódź', 'Rivka', 'Gombos', 'Haas', 'Jozsef', 'Gombos', '1908-07-24', '1906-05-12', 'Wólczańska 45 Łódź Poland 90-608', 'Wólczańska 45 Łódź Poland 90-608'),
('Neu Freimann', '1946-11-23', '1947-01-15', 'Leah', 'Burstein', 'Female', '1930-09-08', 'Hajnóczy u. 25', 'Szeged', 'Hungary', '6722', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Hajnóczy u. 25 Szeged Hungary 6722', 'Hajnóczy u. 25 Szeged Hungary 6722'),
('Bad Reichenhall', '1946-10-24', '1946-12-14', 'Rivka', 'Gombos', 'Female', '1908-07-24', 'Wólczańska 39', 'Łódź', 'Poland', '90-608', NULL, NULL, 'Łódź', 'Golda', 'Schon', 'Klein', 'Zev', 'Schon', '1885-11-14', '1884-01-12', 'Wólczańska 30 Łódź Poland 90-608', 'Wólczańska 30 Łódź Poland 90-608'),
('Wetzlar', '1946-04-15', '1946-04-30', 'Leo', 'Sandor', 'Male', '1911-07-13', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Sima', 'Sandor', 'Hoffman', 'Herman', 'Sandor', '1879-05-09', '1876-02-18', 'Szabó Miklós u. 75 Szombathely Hungary 9700', 'Szabó Miklós u. 75 Szombathely Hungary 9700'),
('Babenhausen', '1946-12-15', NULL, 'Freida', 'Gombos', 'Female', '1908-07-24', 'Wólczańska 39', 'Łódź', 'Poland', '90-608', NULL, NULL, 'Łódź', 'Golda', 'Schon', 'Klein', 'Zev', 'Schon', '1885-11-14', '1884-01-12', 'Wólczańska 30 Łódź Poland 90-608', 'Wólczańska 30 Łódź Poland 90-608'),
('Babenhausen', '1946-08-12', NULL, 'Esther', 'Burstein', 'Female', '1930-09-08', 'Hajnóczy u. 25', 'Szeged', 'Hungary', '6722', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Hajnóczy u. 25 Szeged Hungary 6722', 'Hajnóczy u. 25 Szeged Hungary 6722'),
('Stuttgart', '1946-07-15', '1946-12-22', 'Faiga', 'Scharfstein', 'Female', '1927-08-13', 'Erich-Weinert-Straße 13', 'Leipzig', 'Germany', '04105', NULL, NULL, 'Leipzig', 'Shaindel', 'Scharfstein', 'Markus', 'Jozsef', 'Scharfstein', '1903-04-27', '1901-11-19', 'Erich-Weinert-Straße 13 Leipzig Germany 04105', 'Erich-Weinert-Straße 13 Leipzig Germany 04105'),
('Babenhausen', '1946-08-23', '1946-12-10', 'Malka', 'Sandor', 'Female', '1930-02-18', 'Szabó Miklós u. 72', 'Szombathely', 'Hungary', '9700', NULL, NULL, 'Szombathely', 'Shaindel', 'Sandor', 'Weisz', 'Leo', 'Sandor', '1910-01-19', '1911-07-13', 'Szabó Miklós u. 72 Szombathely Hungary 9700', 'Szabó Miklós u. 72 Szombathely Hungary 9700'),
('Bergen-Belsen', '1946-09-20', '1947-07-17', 'Abraham', 'Berner', 'Male', '1935-05-03', 'Aleja Pułkownika Władysława Beliny-Prażmowskiego 48', 'Kraków', 'Poland', '31-514', '1947-07-16', 'Jewish cemetery of Kleinbardorf, Kraków', 'Kraków', 'Raizel', 'Berner', 'Grunfeld', 'Marton', 'Berner', '1905-05-01', '1908-11-09', 'Aleja Pułkownika Władysława Beliny-Prażmowskiego 48 Kraków Poland 31-514', 'Aleja Pułkownika Władysława Beliny-Prażmowskiego 48 Kraków Poland 31-514'),
('Stuttgart', '1946-03-07', '1946-11-23', 'Leah', 'Burstein', 'Female', '1930-09-08', 'Hajnóczy u. 25', 'Szeged', 'Hungary', '6722', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Hajnóczy u. 25 Szeged Hungary 6722', 'Hajnóczy u. 25 Szeged Hungary 6722'),
('Babenhausen', '1946-12-26', NULL, 'Jozsef', 'Gombos', 'Male', '1906-05-12', 'Wólczańska 39', 'Łódź', 'Poland', '90-608', NULL, NULL, 'Łódź', 'Perel', 'Gombos', 'Klein', 'Moritz', 'Gombos', '1880-06-17', '1882-12-05', 'Wólczańska 45 Łódź Poland 90-608', 'Wólczańska 45 Łódź Poland 90-608'),
('Bergen-Belsen', '1946-12-22', NULL, 'Faiga', 'Scharfstein', 'Female', '1927-08-13', 'Erich-Weinert-Straße 13', 'Leipzig', 'Germany', '04105', NULL, NULL, 'Leipzig', 'Shaindel', 'Scharfstein', 'Markus', 'Jozsef', 'Scharfstein', '1903-04-27', '1901-11-19', 'Erich-Weinert-Straße 13 Leipzig Germany 04105', 'Erich-Weinert-Straße 13 Leipzig Germany 04105'),
('Bergen-Belsen', '1947-01-15', NULL, 'Leah', 'Burstein', 'Female', '1930-09-08', 'Hajnóczy u. 25', 'Szeged', 'Hungary', '6722', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Hajnóczy u. 25 Szeged Hungary 6722', 'Hajnóczy u. 25 Szeged Hungary 6722'),
-- Additional sample records (Q8)
('Feldafing', '1946-06-01', '1946-09-05', 'Ilona', 'Sandor', 'Female', '1929-11-02', 'Szent Imre tér 4', 'Budapest', 'Hungary', '1111', NULL, NULL, 'Budapest', 'Sima', 'Sandor', 'Hoffman', 'Herman', 'Sandor', '1879-05-09', '1876-02-18', 'Szent Imre tér 4 Budapest Hungary 1111', 'Szent Imre tér 4 Budapest Hungary 1111'),
('Landsberg', '1947-02-01', NULL, 'Marta', 'Gombos', 'Female', '1938-06-21', 'Báthory utca 18', 'Miskolc', 'Hungary', '3525', NULL, NULL, 'Miskolc', 'Rivka', 'Gombos', 'Haas', 'Jozsef', 'Gombos', '1908-07-24', '1906-05-12', 'Báthory utca 18 Miskolc Hungary 3525', 'Báthory utca 18 Miskolc Hungary 3525'),
('Föhrenwald', '1946-11-11', NULL, 'David', 'Burstein', 'Male', '1940-03-03', 'Kossuth Lajos u. 9', 'Szeged', 'Hungary', '6720', NULL, NULL, 'Szeged', 'Devorah', 'Burstein', 'Goldmann', 'David', 'Goldmann', '1910-08-17', '1910-04-19', 'Kossuth Lajos u. 9 Szeged Hungary 6720', 'Kossuth Lajos u. 9 Szeged Hungary 6720');
GO

DECLARE @AsOfDate DATE = '1947-02-01';

-- 1) Leah Burstein is searching for her twin. Show current camp and days there.
SELECT TOP (1)
    DPFirstName,
    DPLastName,
    DpCamp,
    ArrivalDate,
    DATEDIFF(DAY, ArrivalDate, @AsOfDate) AS DaysInCamp
FROM dbo.DpRecords
WHERE DPFirstName = 'Leah'
  AND DPLastName = 'Burstein'
  AND DepartureDate IS NULL
ORDER BY ArrivalDate DESC;

-- 2) Count people currently in each DP camp.
SELECT
    DpCamp,
    COUNT(*) AS CurrentResidents
FROM dbo.DpRecords
WHERE DepartureDate IS NULL
GROUP BY DpCamp
ORDER BY DpCamp;

-- 3) List of the Gombos family.
SELECT
    DPFirstName,
    DPLastName,
    DpCamp,
    ArrivalDate,
    DepartureDate
FROM dbo.DpRecords
WHERE DPLastName = 'Gombos'
ORDER BY DPFirstName, ArrivalDate;

-- 4) Monthly arrivals per DP camp.
SELECT
    DpCamp,
    DATENAME(YEAR, ArrivalDate) AS ArrivalYear,
    DATENAME(MONTH, ArrivalDate) AS ArrivalMonth,
    COUNT(*) AS MonthlyArrivals
FROM dbo.DpRecords
GROUP BY DpCamp, DATENAME(YEAR, ArrivalDate), DATENAME(MONTH, ArrivalDate), YEAR(ArrivalDate), MONTH(ArrivalDate)
ORDER BY DpCamp, YEAR(ArrivalDate), MONTH(ArrivalDate);

-- 5) Number of camps each person went to and list the camps.
SELECT
    DPFirstName,
    DPLastName,
    DateOfBirth,
    COUNT(DISTINCT DpCamp) AS CampsVisited,
    STRING_AGG(DISTINCT DpCamp, ', ') AS CampsList
FROM dbo.DpRecords
GROUP BY DPFirstName, DPLastName, DateOfBirth
ORDER BY DPLastName, DPFirstName;

-- 6) Find Leo Sandor's daughter who is alive and show current camp.
SELECT
    DPFirstName,
    DPLastName,
    DpCamp,
    ArrivalDate,
    BunkNumber,
    RegistrationNumber
FROM dbo.DpRecords
WHERE FatherFirstName = 'Leo'
  AND FatherLastName = 'Sandor'
  AND DateDied IS NULL
  AND DepartureDate IS NULL
ORDER BY ArrivalDate DESC;

-- 7) Order records by DP last name and then by camp.
SELECT
    DPFirstName,
    DPLastName,
    DpCamp,
    ArrivalDate,
    DepartureDate
FROM dbo.DpRecords
ORDER BY DPLastName, DpCamp;
