CREATE PROCEDURE GetStudentDetails
   
AS
BEGIN
    SELECT
        StudentID,
        StudentName,
        Age,
        ClassID,
        Marks,
        RollNumber,
        StudentMail
    FROM Students
END;
GO
















