
CREATE TABLE Functions (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255)
)

CREATE TABLE Employees (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    Password NVARCHAR(55) NOT NULL,
    FunctionID INT NOT NULL,
    FOREIGN KEY (FunctionID) REFERENCES Functions(ID)
)

CREATE TABLE Subactivities (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL,
    ShortDescription NVARCHAR(255),
    Hours INT,
    Date DATE,
    Equipment NVARCHAR(255)
)

CREATE TABLE Children (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    SubactivityID INT NOT NULL,
    Age INT,
    FOREIGN KEY (SubactivityID) REFERENCES Subactivities(ID)
);

CREATE TABLE Members (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    SubActivityID INT,
    Language NVARCHAR(50),
    FOREIGN KEY (SubActivityID) REFERENCES Subactivities(ID)
);


CREATE TABLE Reservation (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    Timestamp DATETIME DEFAULT GETDATE(),
    MembersID INT NOT NULL,
    Location NVARCHAR(50),
    FOREIGN KEY (MembersID) REFERENCES Members(ID)
);


CREATE TABLE ReservationChildren (
    ID INT IDENTITY(1,1) PRIMARY KEY,
    ReservationID INT NOT NULL,
    ChildID INT NOT NULL,
    FOREIGN KEY (ReservationID) REFERENCES Reservation(ID),
    FOREIGN KEY (ChildID) REFERENCES Children(ID)
);