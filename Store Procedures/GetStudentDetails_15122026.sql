CREATE PROCEDURE GetStudentDetails
   
AS
BEGIN
    SELECT
        StudentID,
        StudentName,
        Age,
        ClassID,
        Marks,
        RollNumber
    FROM Students
END;
GO
















