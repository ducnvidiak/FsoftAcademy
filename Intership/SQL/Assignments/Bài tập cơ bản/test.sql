select C.CustName, O.OrderDate FROM Customers AS C 
    INNER JOIN Orders AS O 
    ON C.CustID = O.CustID