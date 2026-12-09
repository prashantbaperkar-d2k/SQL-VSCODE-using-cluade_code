CREATE PROCEDURE UpdateStudent
  
AS
BEGIN
    UPDATE Students
    SET
        Age = 23,
        ClassID = 102,
        Marks = 50
    WHERE StudentID = 1;
END;
GO