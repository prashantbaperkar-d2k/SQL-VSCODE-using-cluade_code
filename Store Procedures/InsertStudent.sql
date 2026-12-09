CREATE PROCEDURE InsertStudent
AS
BEGIN
    INSERT INTO Students
    (
        StudentID,
        StudentName,
        Age,
        ClassID,
        Marks,
        RollNumber
    )
    VALUES
    (1, 'Rahul', 20, 101, 85, 1),
    (2, 'Amit', 21, 102, 90, 2),
    (3, 'Priya', 19, 101, 95, 3);
END;
GO