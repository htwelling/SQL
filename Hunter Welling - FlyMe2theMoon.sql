-- --------------------------------------------------------------------------------
-- Name: Hunter Welling 
 
-- Abstract: FlyMe2theMoon
-- --------------------------------------------------------------------------------

-- --------------------------------------------------------------------------------
-- Options
-- --------------------------------------------------------------------------------
USE dbFlyMe2theMoon;     
SET NOCOUNT ON;  

-- --------------------------------------------------------------------------------
--						Problem #10
-- --------------------------------------------------------------------------------

-- Drop Table Statements
IF OBJECT_ID ('TPilotFlights')			IS NOT NULL DROP TABLE TPilotFlights
IF OBJECT_ID ('TAttendantFlights')		IS NOT NULL DROP TABLE TAttendantFlights
IF OBJECT_ID ('TFlightPassengers')		IS NOT NULL DROP TABLE TFlightPassengers
IF OBJECT_ID ('TMaintenanceMaintenanceWorkers')			IS NOT NULL DROP TABLE TMaintenanceMaintenanceWorkers

IF OBJECT_ID ('TPassengers')			IS NOT NULL DROP TABLE TPassengers
IF OBJECT_ID ('TPilots')				IS NOT NULL DROP TABLE TPilots
IF OBJECT_ID ('TAttendants')			IS NOT NULL DROP TABLE TAttendants
IF OBJECT_ID ('TMaintenanceWorkers')	IS NOT NULL DROP TABLE TMaintenanceWorkers
IF OBJECT_ID ('TEmployee')				IS NOT NULL DROP TABLE TEmployee --New for project

IF OBJECT_ID ('TFlights')				IS NOT NULL DROP TABLE TFlights
IF OBJECT_ID ('TMaintenances')			IS NOT NULL DROP TABLE TMaintenances
IF OBJECT_ID ('TPlanes')				IS NOT NULL DROP TABLE TPlanes
IF OBJECT_ID ('TPlaneTypes')			IS NOT NULL DROP TABLE TPlaneTypes
IF OBJECT_ID ('TPilotRoles')			IS NOT NULL DROP TABLE TPilotRoles
IF OBJECT_ID ('TAirports')				IS NOT NULL DROP TABLE TAirports
IF OBJECT_ID ('TStates')				IS NOT NULL DROP TABLE TStates

-- --------------------------------------------------------------------------------
--	Step #1 : Create table 
-- --------------------------------------------------------------------------------

CREATE TABLE TPassengers
(
	 intPassengerID			INTEGER			NOT NULL
	,strFirstName			VARCHAR(255)	NOT NULL
	,strLastName			VARCHAR(255)	NOT NULL
	,strAddress				VARCHAR(255)	NOT NULL
	,strCity				VARCHAR(255)	NOT NULL
	,intStateID				INTEGER			NOT NULL
	,strZip					VARCHAR(255)	NOT NULL
	,strPhoneNumber			VARCHAR(255)	NOT NULL
	,strEmail				VARCHAR(255)	NOT NULL
	,strPassengerLoginID	VARCHAR(255)	NOT NULL --New for project
	,strPassengerPassword	VARCHAR(255)	NOT NULL --New for project
	,dtmDateOfBirth			DATETIME		NOT NULL --New for project
	,CONSTRAINT TPassengers_PK PRIMARY KEY ( intPassengerID )
)


CREATE TABLE TPilots
(
	 intPilotID				INTEGER			NOT NULL
	,strFirstName			VARCHAR(255)	NOT NULL
	,strLastName			VARCHAR(255)	NOT NULL
	,strEmployeeID			VARCHAR(255)	NOT NULL
	,dtmDateOfHire			DATETIME		NOT NULL
	,dtmDateOfTermination	DATETIME		NOT NULL
	,dtmDateOfLicense		DATETIME		NOT NULL
	,intPilotRoleID			INTEGER			NOT NULL

	,CONSTRAINT TPilots_PK PRIMARY KEY ( intPilotID )
)


CREATE TABLE TAttendants
(
	 intAttendantID			INTEGER			NOT NULL
	,strFirstName			VARCHAR(255)	NOT NULL
	,strLastName			VARCHAR(255)	NOT NULL
	,strEmployeeID			VARCHAR(255)	NOT NULL
	,dtmDateOfHire			DATETIME		NOT NULL
	,dtmDateOfTermination	DATETIME		NOT NULL
	,CONSTRAINT TAttendants_PK PRIMARY KEY ( intAttendantID )
)


CREATE TABLE TMaintenanceWorkers
(
	 intMaintenanceWorkerID	INTEGER			NOT NULL
	,strFirstName			VARCHAR(255)	NOT NULL
	,strLastName			VARCHAR(255)	NOT NULL
	,strEmployeeID			VARCHAR(255)	NOT NULL
	,dtmDateOfHire			DATETIME		NOT NULL
	,dtmDateOfTermination	DATETIME		NOT NULL
	,dtmDateOfCertification	DATETIME		NOT NULL
	,CONSTRAINT TMaintenanceWorkers_PK PRIMARY KEY ( intMaintenanceWorkerID )
)


CREATE TABLE TStates
(
	 intStateID			INTEGER			NOT NULL
	,strState			VARCHAR(255)	NOT NULL
	,CONSTRAINT TStates_PK PRIMARY KEY ( intStateID )
)


CREATE TABLE TFlights
(
	 intFlightID			INTEGER			NOT NULL
	,strFlightNumber		VARCHAR(255)	NOT NULL
	,dtmFlightDate			DATETIME		NOT NULL
	,dtmTimeofDeparture		TIME			NOT NULL
	,dtmTimeOfLanding		TIME			NOT NULL
	,intFromAirportID		INTEGER			NOT NULL
	,intToAirportID			INTEGER			NOT NULL
	,intMilesFlown			INTEGER			NOT NULL
	,intPlaneID				INTEGER			NOT NULL
	,CONSTRAINT TFlights_PK PRIMARY KEY ( intFlightID )
)


CREATE TABLE TMaintenances
(
	 intMaintenanceID		INTEGER			NOT NULL
	,strWorkCompleted		VARCHAR(8000)	NOT NULL
	,dtmMaintenanceDate		DATETIME		NOT NULL
	,intPlaneID				INTEGER			NOT NULL
	,CONSTRAINT TMaintenances_PK PRIMARY KEY ( intMaintenanceID )
)


CREATE TABLE TPlanes
(
	 intPlaneID				INTEGER			NOT NULL
	,strPlaneNumber			VARCHAR(255)	NOT NULL
	,intPlaneTypeID			INTEGER			NOT NULL
	,CONSTRAINT TPlanes_PK PRIMARY KEY ( intPlaneID )
)


CREATE TABLE TPlaneTypes	
(
	 intPlaneTypeID			INTEGER			NOT NULL
	,strPlaneType			VARCHAR(255)	NOT NULL
	,CONSTRAINT TPlaneTypes_PK PRIMARY KEY ( intPlaneTypeID )
)


CREATE TABLE TPilotRoles	
(
	 intPilotRoleID			INTEGER			NOT NULL
	,strPilotRole			VARCHAR(255)	NOT NULL
	,CONSTRAINT TPilotRoles_PK PRIMARY KEY ( intPilotRoleID )
)


CREATE TABLE TAirports
(
	 intAirportID			INTEGER			NOT NULL
	,strAirportCity			VARCHAR(255)	NOT NULL
	,strAirportCode			VARCHAR(255)	NOT NULL
	,CONSTRAINT TAirports_PK PRIMARY KEY ( intAirportID )
)


CREATE TABLE TPilotFlights
(
	 intPilotFlightID		INTEGER			NOT NULL
	,intPilotID				INTEGER			NOT NULL
	,intFlightID			INTEGER			NOT NULL
	,CONSTRAINT TPilotFlights_PK PRIMARY KEY ( intPilotFlightID )
)


CREATE TABLE TAttendantFlights
(
	 intAttendantFlightID		INTEGER			NOT NULL
	,intAttendantID				INTEGER			NOT NULL
	,intFlightID				INTEGER			NOT NULL
	,CONSTRAINT TAttendantFlights_PK PRIMARY KEY ( intAttendantFlightID )
)


CREATE TABLE TFlightPassengers
(
	 intFlightPassengerID		INTEGER			NOT NULL
	,intFlightID				INTEGER			NOT NULL
	,intPassengerID				INTEGER			NOT NULL
	,strSeat					VARCHAR(255)	NOT NULL
	,decFlightCost				DECIMAL			NOT NULL --New for project
	,CONSTRAINT TFlightPassengers_PK PRIMARY KEY ( intFlightPassengerID )
)


CREATE TABLE TMaintenanceMaintenanceWorkers
(
	 intMaintenanceMaintenanceWorkerID		INTEGER			NOT NULL
	,intMaintenanceID						INTEGER			NOT NULL
	,intMaintenanceWorkerID					INTEGER			NOT NULL
	,intHours								INTEGER			NOT NULL
	,CONSTRAINT TMaintenanceMaintenanceWorkers_PK PRIMARY KEY ( intMaintenanceMaintenanceWorkerID )
)

CREATE TABLE TEmployee --New for project
(
	 intEmployeeID				INTEGER				NOT NULL
	,strEmployeeLoginID			VARCHAR(255)		NOT NULL
	,strEmployeePassword		VARCHAR(255)		NOT NULL
	,strEmployeeRole			VARCHAR(255)		NOT NULL --Admin, Pilot, or Attendant
	,intEmployeePersonID		INTEGER				NOT NULL --FK to Attendant/Pilot table
	,CONSTRAINT TEmployee_PK PRIMARY KEY ( intEmployeeID )
)

-- --------------------------------------------------------------------------------
--	Step #2 : Establish Referential Integrity 
-- --------------------------------------------------------------------------------
--
-- #	Child							Parent						Column
-- -	-----							------						---------
-- 1	TPassengers						TStates						intStateID	
-- 2	TFlightPassenger				TPassengers					intPassengerID
-- 3	TFlights						TPlanes						intPlaneID
-- 4	TFlights						TAirports					intFromAiportID
-- 5	TFlights						TAirports					intToAiportID
-- 6	TPilotFlights					TFlights					intFlightID
-- 7	TAttendantFlights				TFlights					intFlightID
-- 8	TPilotFlights					TPilots						intPilotID
-- 9	TAttendantFlights				TAttendants					intAttendantID
-- 10	TPilots							TPilotRoles					intPilotRoleID
-- 11	TPlanes							TPlaneTypes					intPlaneTypeID
-- 12	TMaintenances					TPlanes						intPlaneID
-- 13	TMaintenanceMaintenanceWorkers	TMaintenance				intMaintenanceID
-- 14	TMaintenanceMaintenanceWorkers	TMaintenanceWorker			intMaintenanceWorkerID
-- 15	TFlightPassenger				TFlights					intFlightID

--1
ALTER TABLE TPassengers ADD CONSTRAINT TPassengers_TStates_FK 
FOREIGN KEY ( intStateID ) REFERENCES TStates ( intStateID )

--2
ALTER TABLE TFlightPassengers ADD CONSTRAINT TPFlightPassengers_TPassengers_FK 
FOREIGN KEY ( intPassengerID ) REFERENCES TPassengers ( intPassengerID )

--3
ALTER TABLE TFlights	 ADD CONSTRAINT TFlights_TPlanes_FK 
FOREIGN KEY ( intPlaneID ) REFERENCES TPlanes ( intPlaneID )

--4
ALTER TABLE TFlights	 ADD CONSTRAINT TFlights_TFromAirports_FK 
FOREIGN KEY ( intFromAirportID ) REFERENCES TAirports ( intAirportID )

--5
ALTER TABLE TFlights	 ADD CONSTRAINT TFlights_TToAirports_FK 
FOREIGN KEY ( intToAirportID ) REFERENCES TAirports ( intAirportID )

--6
ALTER TABLE TPilotFlights	 ADD CONSTRAINT TPilotFlights_TFlights_FK 
FOREIGN KEY ( intFlightID ) REFERENCES TFlights (intFlightID )  

--7
ALTER TABLE TAttendantFlights	 ADD CONSTRAINT TAttendantFlights_TFlights_FK 
FOREIGN KEY ( intFlightID ) REFERENCES TFlights (intFlightID ) 

--8
ALTER TABLE TPilotFlights	 ADD CONSTRAINT TPilotFlights_TPilots_FK 
FOREIGN KEY ( intPilotID ) REFERENCES TPilots (intPilotID ) 

--9
ALTER TABLE TAttendantFlights	 ADD CONSTRAINT TAttendantFlights_TAttendants_FK 
FOREIGN KEY ( intAttendantID ) REFERENCES TAttendants (intAttendantID )

--10
ALTER TABLE TPilots	 ADD CONSTRAINT TPilots_TPilotRoles_FK 
FOREIGN KEY ( intPilotRoleID ) REFERENCES TPilotRoles (intPilotRoleID )  

--11
ALTER TABLE TPlanes	 ADD CONSTRAINT TPlanes_TPlaneTypes_FK 
FOREIGN KEY ( intPlaneTypeID ) REFERENCES TPlaneTypes (intPlaneTypeID )  

--12
ALTER TABLE TMaintenances	 ADD CONSTRAINT TMaintenances_TPlanes_FK 
FOREIGN KEY ( intPlaneID ) REFERENCES TPlanes (intPlaneID )  

--13
ALTER TABLE TMaintenanceMaintenanceWorkers	 ADD CONSTRAINT TMaintenanceMaintenanceWorkers_TMaintenances_FK 
FOREIGN KEY ( intMaintenanceID ) REFERENCES TMaintenances (intMaintenanceID ) 

--14
ALTER TABLE TMaintenanceMaintenanceWorkers	 ADD CONSTRAINT TMaintenanceMaintenanceWorkers_TMaintenanceWorkers_FK 
FOREIGN KEY ( intMaintenanceWorkerID ) REFERENCES TMaintenanceWorkers (intMaintenanceWorkerID ) 

--15
ALTER TABLE TFlightPassengers	 ADD CONSTRAINT TFlightPassengers_TFlights_FK 
FOREIGN KEY ( intFlightID ) REFERENCES TFlights (intFlightID ) 

-- --------------------------------------------------------------------------------
--	Step #3 : Add Data - INSERTS
-- --------------------------------------------------------------------------------
INSERT INTO TEmployee( intEmployeeID, strEmployeeLoginID, strEmployeePassword, strEmployeeRole, intEmployeePersonID)
VALUES				--Logins for Pilots
					(1, 'Pilot_Tip', '11111', 'Pilot', 1)
				   ,(2, 'Pilot_Ima', '22222', 'Pilot', 2)
				   ,(3, 'Pilot_Hugh', '33333', 'Pilot', 3)
				   ,(4, 'Pilot_IWanna', '44444', 'Pilot', 4)
				   ,(5, 'Pilot_Rose', '55555', 'Pilot', 5)

				   --Logins for Attendants
				   ,(6, 'Att_Miller', '11111', 'Attendant', 1)
				   ,(7, 'Att_Sherley', '22222', 'Attendant', 2)
				   ,(8, 'Att_Buhh', '33333', 'Attendant', 3)
				   ,(9, 'Att_Myles', '44444', 'Attendant', 4)
				   ,(10, 'Att_Walker', '55555', 'Attendant', 5)

				   --Login for Admin
				   ,(11, 'Admin', '11111', 'Admin', 0)
				   ,(12, 'Ad_Min', '22222', 'Admin', 0)

INSERT INTO TStates( intStateID, strState)
VALUES				(1, 'Ohio')
				   ,(2, 'Kentucky')
				   ,(3, 'Indiana')


INSERT INTO TPilotRoles( intPilotRoleID, strPilotRole)
VALUES				(1, 'Co-Pilot')
				   ,(2, 'Captain')

				
INSERT INTO TPlaneTypes( intPlaneTypeID, strPlaneType)
VALUES				(1, 'Airbus A350')
				   ,(2, 'Boeing 747-8')
				   ,(3, 'Boeing 767-300F')


INSERT INTO TPlanes( intPlaneID, strPlaneNumber, intPlaneTypeID)
VALUES				(1, '4X887G', 1)
				   ,(2, '5HT78F', 2)
				   ,(3, '5TYY65', 2)
				   ,(4, '4UR522', 1)
				   ,(5, '6OP3PK', 3)
				   ,(6, '67TYHH', 3)


INSERT INTO TAirports( intAirportID, strAirportCity, strAirportCode)
VALUES				(1, 'Cincinnati', 'CVG')
				   ,(2, 'Miami', 'MIA')
				   ,(3, 'Ft. Meyer', 'RSW')
				   ,(4, 'Louisville',  'SDF')
				   ,(5, 'Denver', 'DEN')
				   ,(6, 'Orlando', 'MCO' )


INSERT INTO TPassengers (intPassengerID, strFirstName, strLastName, strAddress, strCity, intStateID, strZip, strPhoneNumber, strEmail, strPassengerLoginID, strPassengerPassword, dtmDateOfBirth)
VALUES				  (1, 'Knelly', 'Nervious', '321 Elm St.', 'Cincinnati', 1, '45201', '5135553333', 'nnelly@gmail.com', 'KNervious', '11111', '5/12/1995')
					 ,(2, 'Orville', 'Waite', '987 Oak St.', 'Cleveland', 1, '45218', '5135556333', 'owright@gmail.com', 'OWaite', '22222', '7/27/2001')
					 ,(3, 'Eileen', 'Awnewe', '1569 Windisch Rd.', 'Dayton', 1, '45069', '5135555333', 'eonewe1@yahoo.com', 'EAwnewe', '33333', '2/27/1978')
					 ,(4, 'Bob', 'Eninocean', '44561 Oak Ave.', 'Florence', 2, '45246', '8596663333', 'bobenocean@gmail.com', 'BEninocean', '44444', '1/4/2022')
					 ,(5, 'Ware', 'Hyjeked', '44881 Pine Ave.', 'Aurora', 3, '45546', '2825553333', 'Hyjekedohmy@gmail.com', 'WHyjeked', '55555', '12/15/1960')
					 ,(6, 'Kay', 'Oss', '4484 Bushfield Ave.', 'Lawrenceburg', 3, '45546', '2825553333', 'wehavekayoss@gmail.com', 'KOss', '66666', '4/30/2005')


INSERT INTO TPilots (intPilotID, strFirstName, strLastName, strEmployeeID, dtmDateofHire, dtmDateofTermination, dtmDateofLicense, intPilotRoleID)
VALUES				  (1, 'Tip', 'Seenow', '12121', '1/1/2015', '1/1/2099', '12/1/2014', 1)
					 ,(2, 'Ima', 'Soring', '13322', '1/1/2016', '1/1/2099', '12/1/2015', 1)
					 ,(3, 'Hugh', 'Encharge', '16666', '1/1/2017', '1/1/2099', '12/1/2016', 2)
					 ,(4, 'Iwanna', 'Knapp', '17676', '1/1/2014', '1/1/2015', '12/1/2013', 1)
					 ,(5, 'Rose', 'Ennair', '19909', '1/1/2012', '1/1/2099', '12/1/2011', 2)


INSERT INTO TAttendants (intAttendantID, strFirstName, strLastName, strEmployeeID, dtmDateofHire, dtmDateofTermination)
VALUES				  (1, 'Miller', 'Tyme', '22121', '1/1/2015', '1/1/2099')
					 ,(2, 'Sherley', 'Ujest', '23322', '1/1/2016', '1/1/2099')
					 ,(3, 'Buhh', 'Biy', '26666', '1/1/2017', '1/1/2099')
					 ,(4, 'Myles', 'Amanie', '27676', '1/1/2014', '1/1/2015')
					 ,(5, 'Walker', 'Toexet', '29909', '1/1/2012', '1/1/2099')


INSERT INTO TMaintenanceWorkers (intMaintenanceWorkerID, strFirstName, strLastName, strEmployeeID, dtmDateofHire, dtmDateofTermination, dtmDateOfCertification)
VALUES				  (1, 'Gressy', 'Nuckles', '32121', '1/1/2015', '1/1/2099', '12/1/2014')
					 ,(2, 'Bolt', 'Izamiss', '33322', '1/1/2016', '1/1/2099', '12/1/2015')
					 ,(3, 'Sharon', 'Urphood', '36666', '1/1/2017', '1/1/2099','12/1/2016')
					 ,(4, 'Ides', 'Racrozed', '37676', '1/1/2014', '1/1/2015','12/1/2013')
					

INSERT INTO TMaintenances (intMaintenanceID, strWorkCompleted, dtmMaintenanceDate, intPlaneID)
VALUES				  (1, 'Fixed Wing', '1/1/2022', 1)
					 ,(2, 'Repaired Flat Tire', '3/1/2022', 2)
					 ,(3, 'Added Wiper Fluid', '4/1/2022', 3)
					 ,(4, 'Tightened Engine to Wing', '5/1/2022', 2)
					 ,(5, '100,000 mile checkup', '3/10/2022', 4)
					 ,(6, 'Replaced Loose Door', '4/10/2022', 6)
					 ,(7, 'Trapped Raccoon in Cargo Hold', '5/1/2022', 6)


INSERT INTO TFlights (intFlightID, dtmFlightDate, strFlightNumber,  dtmTimeofDeparture, dtmTimeOfLanding, intFromAirportID, intToAirportID, intMilesFlown, intPlaneID)
VALUES				  (1, '4/1/2022', '111', '10:00:00', '12:00:00', 1, 2, 1200, 2)
					 ,(2, '4/4/2022', '222','13:00:00', '15:00:00', 1, 3, 1000, 2)
					 ,(3, '4/5/2022', '333','15:00:00', '17:00:00', 1, 5, 1200, 3)
					 ,(4, '4/16/2022','444', '10:00:00', '12:00:00', 4, 6, 1100, 3)
					 ,(5, '3/14/2022','555', '18:00:00', '20:00:00', 2, 1, 1200, 3)
					 ,(6, '3/21/2022','666', '19:00:00', '21:00:00', 3, 1, 1000, 1)
					 ,(7, '3/11/2022', '777','20:00:00', '22:00:00', 3, 6, 1400, 4)
					 ,(8, '3/17/2022', '888','09:00:00', '11:00:00', 6, 4, 1100, 5)
					 ,(9, '4/19/2022', '999','08:00:00', '10:00:00', 4, 2, 1000, 6)
					 ,(10, '4/22/2022', '091','10:00:00', '12:00:00', 2, 1, 1200, 6)
					 ,(11, '5/3/2026', '122', '11:00:00', '1:00:00', 3, 2, 1300, 3) --New
					 ,(12, '2/17/2026', '144', '3:00:00', '5:00:00', 2, 1, 1100, 1) --New
					 ,(13, '3/29/2026', '212', '7:00:00', '10:00:00', 4, 3, 1250, 2) --New
					 ,(14, '4/1/2026', '313', '2:00:00', '4:30:00', 1, 3, 1375, 1) --New
					 ,(15, '2/27/2026', '414', '3:45:00', '5:30:00', 3, 2, 1400, 3) --New


INSERT INTO TPilotFlights ( intPilotFlightID, intPilotID, intFlightID)
VALUES				 ( 1, 1, 2 )
					,( 2, 1, 3 )
					,( 3, 3, 3 )
					,( 4, 3, 2 )
					,( 5, 5, 1 )
					,( 6, 2, 1 )
					,( 7, 3, 4 )
					,( 8, 2, 4 )
					,( 9, 2, 5 )
					,( 10, 3, 5 )
					,( 11, 5, 6 )
					,( 12, 1, 6 )


INSERT INTO TAttendantFlights ( intAttendantFlightID, intAttendantID, intFlightID)
VALUES				( 1, 1, 2 )
					,( 2, 2, 3 )
					,( 3, 3, 3 )
					,( 4, 4, 2 )
					,( 5, 5, 1 )
					,( 6, 1, 1 )
					,( 7, 2, 4 )
					,( 8, 3, 4 )
					,( 9, 4, 5 )
					,( 10, 5, 5 )
					,( 11, 5, 6 )
					,( 12, 1, 6 )
					

INSERT INTO TFlightPassengers ( intFlightPassengerID, intFlightID, intPassengerID, strSeat, decFlightCost)
VALUES				 ( 1, 1, 1, '1A', 350 )
					,( 2, 1, 2, '2A', 300 )
					,( 3, 1, 3, '1B', 400 )
					,( 4, 1, 4, '1C', 450 )
					,( 5, 1, 5, '1D', 150 )
					,( 6, 2, 5, '1A', 175 )
					,( 7, 2, 4, '2A', 200 )
					,( 8, 2, 3, '1B', 250 )
					,( 9, 3, 1, '1B', 275 )
					,( 10, 3, 2, '2A', 300 )
					,( 11, 3, 3, '1B', 175 )
					,( 12, 3, 4, '1C', 185 )
					,( 13, 3, 5, '1D', 215 )
					,( 14, 4, 2, '1A', 235 )
					,( 15, 4, 3, '1B', 400 )
					,( 16, 4, 4, '1C', 235 )
					,( 17, 4, 5, '1D', 175 )
					,( 18, 5, 1, '1A', 195 )
					,( 19, 5, 2, '2A', 210 )
					,( 20, 5, 3, '1B', 315 )
					,( 21, 5, 4, '2B', 95 )
					,( 22, 6, 1, '1A', 105 )
					,( 23, 6, 2, '2A', 160 )
					,( 24, 6, 3, '3A', 176 )
					

INSERT INTO TMaintenanceMaintenanceWorkers ( intMaintenanceMaintenanceWorkerID, intMaintenanceID, intMaintenanceWorkerID, intHours)
VALUES				 ( 1, 2, 1, 2 )
					,( 2, 4, 1, 3 )
					,( 3, 2, 3, 4 )
					,( 4, 1, 4, 2 )
					,( 5, 3, 4, 2 )
					,( 6, 4, 3, 5 )
					,( 7, 5, 1, 7 )
					,( 8, 6, 1, 2 )
					,( 9, 7, 3, 4 )
					,( 10, 4, 4, 1 )
					,( 11, 3, 3, 4 )
					,( 12, 7, 3, 8 )

GO
CREATE PROCEDURE usp_GetAllAttendants
AS
BEGIN
    SELECT 
        intAttendantID,
        strFirstName,
        strLastName,
        strEmployeeID,
        dtmDateOfHire,
        dtmDateOfTermination
    FROM TAttendants
    ORDER BY strLastName, strFirstName;
END;

GO
CREATE PROCEDURE usp_GetAttendantByID
    @AttendantID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT 
        A.intAttendantID,
        A.strFirstName,
        A.strLastName,
        A.strEmployeeID,
        A.dtmDateOfHire,
        A.dtmDateOfTermination,
        E.intEmployeeID AS EmployeeTableID,
        E.strEmployeeLoginID,
        E.strEmployeePassword,
        E.strEmployeeRole
    FROM TAttendants AS A
    LEFT JOIN TEmployee AS E
        ON E.intEmployeePersonID = A.intAttendantID
    WHERE A.intAttendantID = @AttendantID
      AND (E.strEmployeeRole = 'Attendant' OR E.strEmployeeRole IS NULL);
END;

GO
CREATE PROCEDURE usp_GetFlightsByAttendant
    @AttendantID INT
AS
BEGIN
    SELECT 
        F.intFlightID,
        F.dtmFlightDate,
        F.strFlightNumber,
        F.dtmTimeOfDeparture,
        F.dtmTimeOfLanding,
        F.intFromAirportID,
        F.intToAirportID,
        F.intMilesFlown
    FROM TAttendantFlights AF
    JOIN TFlights F ON AF.intFlightID = F.intFlightID
    WHERE AF.intAttendantID = @AttendantID
    ORDER BY F.dtmFlightDate;
END;

GO
CREATE PROCEDURE usp_GetFutureFlightsByPilot
    @PilotID INT
AS
BEGIN
    SELECT 
        F.intFlightID,
        F.dtmFlightDate,
        F.strFlightNumber,
        F.dtmTimeOfDeparture,
        F.dtmTimeOfLanding,
        F.intFromAirportID,
        F.intToAirportID,
        F.intMilesFlown
    FROM TPilotFlights PF
    JOIN TFlights F ON PF.intFlightID = F.intFlightID
    WHERE PF.intPilotID = @PilotID
      AND F.dtmFlightDate > GETDATE()
    ORDER BY F.dtmFlightDate;
END;

GO
CREATE PROCEDURE usp_CountFlightsByAttendant
    @AttendantID INT
AS
BEGIN
    SELECT 
        COUNT(*) AS TotalFlights
    FROM TAttendantFlights
    WHERE intAttendantID = @AttendantID;
END;

GO
CREATE PROCEDURE usp_GetPilotTotalMiles
    @PilotID INT
AS
BEGIN
    SELECT 
        SUM(F.intMilesFlown) AS TotalMilesFlown
    FROM TPilotFlights PF
    JOIN TFlights F ON PF.intFlightID = F.intFlightID
    WHERE PF.intPilotID = @PilotID;
END;

GO
CREATE PROCEDURE usp_GetFlightDetails
AS
BEGIN
    SELECT
        F.intFlightID,
        F.strFlightNumber,
        F.dtmFlightDate,
        F.dtmTimeOfDeparture,
        F.dtmTimeOfLanding,
        F.intFromAirportID,
        F.intToAirportID,
        F.intMilesFlown
    FROM TFlights F
    JOIN TAirports AFrom ON F.intFromAirportID = AFrom.intAirportID
    JOIN TAirports ATo   ON F.intToAirportID = ATo.intAirportID
    ORDER BY F.dtmFlightDate, F.strFlightNumber;
END;

GO
CREATE PROCEDURE usp_GetPastFlightsByPilot
    @PilotID INT
AS
BEGIN
    SELECT 
        F.intFlightID,
        F.dtmFlightDate,
        F.strFlightNumber,
        F.dtmTimeOfDeparture,
        F.dtmTimeOfLanding,
        F.intFromAirportID,
        F.intToAirportID,
        F.intMilesFlown
    FROM TPilotFlights PF
    JOIN TFlights F ON PF.intFlightID = F.intFlightID
    WHERE PF.intPilotID = @PilotID
      AND F.dtmFlightDate < GETDATE()
    ORDER BY F.dtmFlightDate;
END;

GO
CREATE PROCEDURE usp_GetFutureFlightsByAttendant
    @AttendantID INT
AS
BEGIN
    SELECT 
        F.intFlightID,
        F.strFlightNumber,
        F.dtmTimeOfDeparture,
        F.intMilesFlown,
		F.intToAirportID
    FROM TFlights AS F
    INNER JOIN TAttendantFlights AS AF
        ON F.intFlightID = AF.intFlightID
    WHERE AF.intAttendantID = @AttendantID
      AND F.dtmFlightDate > CONVERT(date, GETDATE())
    ORDER BY F.dtmFlightDate, F.dtmTimeOfDeparture;
END;

GO
CREATE PROCEDURE usp_GetPastFlightsByAttendant
    @AttendantID INT
AS
BEGIN
    SELECT 
        F.intFlightID,
        F.strFlightNumber,
        F.dtmTimeOfDeparture,
        F.intMilesFlown,
		F.intToAirportID
    FROM TFlights AS F
    INNER JOIN TAttendantFlights AS AF
        ON F.intFlightID = AF.intFlightID
    WHERE AF.intAttendantID = @AttendantID
      AND F.dtmFlightDate < CONVERT(date, GETDATE())
    ORDER BY F.dtmFlightDate, F.dtmTimeOfDeparture;
END;

GO
CREATE PROCEDURE usp_UpdateAttendant --Uses Transactions
    @AttendantID          INT,
    @FirstName            VARCHAR(255),
    @LastName             VARCHAR(255),
    @EmployeeID           VARCHAR(255),
    @DateOfHire           DATETIME,
    @DateOfTermination    DATETIME = NULL
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Start a transaction
        BEGIN TRANSACTION;

        -- Perform the update
        UPDATE TAttendants
        SET 
            strFirstName         = @FirstName,
            strLastName          = @LastName,
            strEmployeeID        = @EmployeeID,
            dtmDateOfHire        = @DateOfHire,
            dtmDateOfTermination = @DateOfTermination
        WHERE intAttendantID = @AttendantID;

        -- Commit the transaction if successful
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Rollback the transaction if an error occurs
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Raise the error to the caller
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END;

GO
CREATE PROCEDURE usp_DeleteAttendant
    @intAttendantID INT
AS
BEGIN
    SET XACT_ABORT ON
    BEGIN TRANSACTION;

    -- First remove assignments
    DELETE FROM TAttendantFlights
    WHERE intAttendantID = @intAttendantID;

    -- Now delete the attendant
    DELETE FROM TAttendants
    WHERE intAttendantID = @intAttendantID;

    COMMIT TRANSACTION;
END;

GO
CREATE PROCEDURE usp_DeletePilot
    @intPilotID INT
AS
BEGIN
    SET XACT_ABORT ON
    BEGIN TRANSACTION;

    -- First remove assignments
    DELETE FROM TPilotFlights
    WHERE intPilotID = @intPilotID;

    -- Now delete the Pilot
    DELETE FROM TPilots
    WHERE intPilotID = @intPilotID;

    COMMIT TRANSACTION;
END;

GO
CREATE PROCEDURE usp_AddAttendant --Uses Transactions
(
    @AttendantID INT,
    @FirstName NVARCHAR(255),
    @LastName NVARCHAR(255),
    @EmployeeID NVARCHAR(255),
    @DateOfHire DATETIME,
    @DateOfTermination DATETIME
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        -- Start transaction
        BEGIN TRANSACTION;

        -- Insert the attendant
        INSERT INTO TAttendants
        (
            intAttendantID,
            strFirstName,
            strLastName,
            strEmployeeID,
            dtmDateofHire,
            dtmDateofTermination
        )
        VALUES
        (
            @AttendantID,
            @FirstName,
            @LastName,
            @EmployeeID,
            @DateOfHire,
            @DateOfTermination
        );

        -- Commit the transaction if successful
        COMMIT TRANSACTION;
    END TRY
    BEGIN CATCH
        -- Rollback the transaction if an error occurs
        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        -- Raise the error to the caller
        DECLARE @ErrorMessage NVARCHAR(4000) = ERROR_MESSAGE();
        DECLARE @ErrorSeverity INT = ERROR_SEVERITY();
        DECLARE @ErrorState INT = ERROR_STATE();

        RAISERROR (@ErrorMessage, @ErrorSeverity, @ErrorState);
    END CATCH
END;