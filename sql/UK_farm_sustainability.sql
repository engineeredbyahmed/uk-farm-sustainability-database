/*

This SQL file implements the ERD for the UK Farm Sustainability
Database and inserts the provided sample data.

*/

CREATE DATABASE UK_farm_sustainability;

USE UK_farm_sustainability;
SELECT DATABASE();
CREATE TABLE Farm (
    FarmID INT PRIMARY KEY,
    FarmLocation VARCHAR(40),
    WaterSource VARCHAR(40)
);

INSERT INTO Farm (FarmID, FarmLocation, WaterSource)
VALUES
(2, 'Green Acres, Essex', 'Borehole'),
(3, 'Sunny Fields, Hampshire', 'Rainwater'),
(4, 'Hilltop Farm, Yorkshire', 'Well'),
(5, 'Riverbend Farm, Cornwall', 'River');

INSERT INTO Farm (FarmID, FarmLocation, WaterSource)
VALUES
(1, 'South Farm, Kent', 'River');

/* --------------------------------------------------------- */

CREATE TABLE Crop (
    CropID INT PRIMARY KEY,
    FarmID INT NOT NULL,
    CropName VARCHAR(40) NOT NULL,
    PlantingDate DATE NOT NULL,
    HarvestDate DATE NOT NULL,
    CropYield INT NOT NULL,
    LabourHours INT NOT NULL,
    FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

INSERT INTO Crop
(CropID, FarmID, CropName, PlantingDate, HarvestDate, CropYield, LabourHours)
VALUES
(101, 1, 'Wheat', '2023-03-15', '2023-08-15', 3000, 150),
(102, 1, 'Barley', '2023-03-16', '2023-08-20', 2800, 120),
(201, 2, 'Corn', '2023-04-10', '2023-09-15', 1500, 200),
(202, 2, 'Soybeans', '2023-04-11', '2023-09-20', 1200, 180),
(301, 3, 'Potatoes', '2023-03-20', '2023-07-15', 2000, 160),
(302, 3, 'Carrots', '2023-03-21', '2023-07-20', 2200, 170),
(401, 4, 'Apples', '2023-04-05', '2023-09-10', 1800, 140),
(402, 4, 'Pears', '2023-04-06', '2023-09-15', 1600, 130),
(501, 5, 'Tomatoes', '2023-03-25', '2023-08-10', 2500, 190),
(502, 5, 'Lettuce', '2023-03-26', '2023-08-15', 2400, 175);

/* --------------------------------------------------------- */

CREATE TABLE Soil (
    SoilID INT PRIMARY KEY,
    FarmID INT NOT NULL,
    pHLevel DECIMAL(10,2) NOT NULL,
    NitrogenLevel INT NOT NULL,
    PhosphorusLevel INT NOT NULL,
    PotassiumLevel INT NOT NULL,
    FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

INSERT INTO Soil
(SoilID, FarmID, pHLevel, NitrogenLevel, PhosphorusLevel, PotassiumLevel)
VALUES
(1, 1, 6.5, 50, 20, 180),
(2, 2, 6.8, 40, 25, 160),
(3, 3, 6.2, 30, 15, 150),
(4, 4, 6.4, 45, 22, 175),
(5, 5, 6.7, 55, 28, 200);

/* --------------------------------------------------------- */

CREATE TABLE SustainabilityInitiative (
    InitiativeID INT PRIMARY KEY,
    FarmID INT NOT NULL,
    InitiativeDescription VARCHAR(100) NOT NULL,
    DateInitiated DATE NOT NULL,
    ExpectedImpact VARCHAR(100) NOT NULL,
    EnvironmentalImpactScore INT NOT NULL,
    FOREIGN KEY (FarmID) REFERENCES Farm(FarmID)
);

INSERT INTO SustainabilityInitiative
(InitiativeID, FarmID, InitiativeDescription, DateInitiated, ExpectedImpact, EnvironmentalImpactScore)
VALUES
(1, 1, 'Organic Farming', '2023-01-01', 'Increase in yield', 4),
(2, 2, 'Crop Rotation', '2023-02-15', 'Improved soil quality', 3),
(3, 3, 'Reduced water usage', '2023-03-01', 'Reduced water usage', 5),
(4, 4, 'Soil Health Improvement', '2023-01-20', 'Enhanced nutrient retention', 5),
(5, 5, 'Pesticide Reduction', '2023-02-10', 'Less chemical runoff', 4);

/* --------------------------------------------------------- */

CREATE TABLE Resource(
    ResourceID INT PRIMARY KEY,
    ResourceType VARCHAR(20) NOT NULL
);

INSERT INTO Resource
(ResourceID, ResourceType)
VALUES
(1, 'Water'),
(2, 'Fertilizer'),
(3, 'Energy');

/* --------------------------------------------------------- */

CREATE TABLE ResourceUsage(
    CropID INT NOT NULL,
    ResourceID INT NOT NULL,
    ResourceQuantity INT NOT NULL,
    DateOfApplication DATE NOT NULL,
    PRIMARY KEY (CropID, ResourceID),
    FOREIGN KEY (CropID) REFERENCES Crop(CropID),
    FOREIGN KEY (ResourceID) REFERENCES Resource(ResourceID)
);

INSERT INTO ResourceUsage
(CropID, ResourceID, ResourceQuantity, DateOfApplication)
VALUES
(101, 1, 1000, '2023-03-10'),
(101, 3, 360000, '2023-05-30'),
(102, 2, 200, '2023-04-15'),
(102, 3, 280000, '2023-06-02'),
(201, 1, 800, '2023-04-05'),
(201, 3, 180000, '2023-09-24'),
(202, 2, 150, '2023-04-06'),
(202, 3, 144000, '2023-10-12'),
(301, 1, 1200, '2023-03-18'),
(301, 3, 240000, '2023-05-17'),
(302, 2, 300, '2023-03-19'),
(302, 3, 264000, '2023-05-20'),
(401, 1, 900, '2023-04-02'),
(401, 3, 216000, '2023-07-22'),
(402, 2, 250, '2023-04-03'),
(402, 3, 192000, '2023-07-25'),
(501, 3, 300000, '2023-07-01'),
(501, 1, 1100, '2023-03-22'),
(502, 3, 288000, '2023-06-05'),
(502, 2, 180, '2023-03-24');

/* --------------------------------------------------------- */

SHOW TABLES;

-- To check all tables at once.
SELECT * FROM Farm;
SELECT * FROM Crop;
SELECT * FROM Soil;
SELECT * FROM SustainabilityInitiative;
SELECT * FROM Resource;
SELECT * FROM ResourceUsage;

-- To check all the counts of tables at once.
-- Need to make sure everything is alinged with my CSV.
SELECT COUNT(*) FROM Farm;
SELECT COUNT(*) FROM Crop;
SELECT COUNT(*) FROM Soil;
SELECT COUNT(*) FROM SustainabilityInitiative;
SELECT COUNT(*) FROM Resource;
SELECT COUNT(*) FROM ResourceUsage;

/* --------------------------------------------------------- */
