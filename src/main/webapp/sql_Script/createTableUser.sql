USE cat_store;   
CREATE TABLE User (
	UserID INT NOT NULL AUTO_INCREMENT, 
	FirstName VARCHAR(50), 
	LastName VARCHAR (50) , 
	Email VARCHAR(50), 
	CompanyName VARCHAR(50), 
	Address1 VARCHAR(50), 
	Address2 VARCHAR(50), 
	City VARCHAR(50), 
	State VARCHAR(50), 
	Zip VARCHAR(50), 
	Country VARCHAR(50), 
	CreditCardType VARCHAR(50), 
	CreditCardNumber VARCHAR(50), 
	CreditCardExpirationDate VARCHAR(50), 
	PRIMARY KEY (UserID) 
); 