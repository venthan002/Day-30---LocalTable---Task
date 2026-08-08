# Student GridView Web Application

## Assignment

Create a default Web Application and add a WebForm using System.Data namespace.

Create a local DataTable to store student information and display the student details in a GridView.

## Project Name

StudentGridViewApp

## Technologies Used

- ASP.NET Web Forms
- C#
- System.Data
- DataTable
- GridView

## Student Details

The application stores the following student information:

- Student ID
- Student Name
- Age
- Class

## DataTable

A local DataTable is created using the System.Data namespace.

```csharp
DataTable dt = new DataTable();

dt.Columns.Add("Student ID");
dt.Columns.Add("Student Name");
dt.Columns.Add("Age");
dt.Columns.Add("Class");
