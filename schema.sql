PRAGMA foreign_keys = ON;

CREATE TABLE Customer (
    customerID INTEGER PRIMARY KEY,
    firstname TEXT NOT NULL,
    surname TEXT NOT NULL, 
    email TEXT NOT NULL UNIQUE   
);

CREATE TABLE Product (
    productID INTEGER PRIMARY KEY,
    productName TEXT NOT NULL,
    productCategory TEXT NOT NULL,
    currentPrice INTEGER NOT NULL CHECK (currentPrice >= 0)
);

CREATE TABLE Orders (
    orderID INTEGER PRIMARY KEY,
    customerID INTEGER NOT NULL,
    orderDate TEXT NOT NULL,
    orderStatus TEXT NOT NULL CHECK (orderStatus IN ('pending', 'completed', 'cancelled')),

    FOREIGN KEY (customerID) REFERENCES Customer(customerID)
);

CREATE TABLE OrderItem (
    orderID INTEGER NOT NULL,
    productID INTEGER NOT NULL,
    productQty INTEGER NOT NULL CHECK (productQty > 0),
    unitPriceAtPurchase INTEGER NOT NULL CHECK (unitPriceAtPurchase >= 0),

    PRIMARY KEY (orderID, productID),
    FOREIGN KEY (orderID) REFERENCES Orders(orderID),
    FOREIGN KEY (productID) REFERENCES Product(productID)
);