<%@ Page Language="C#" AutoEventWireup="true"
    CodeBehind="Student.aspx.cs"
    Inherits="StudentGridViewApp.Student" %>

<!DOCTYPE html>

<html>
<head runat="server">
    <title>Student Details</title>

    <style>
        body {
            font-family: Arial;
            margin: 40px;
        }

        .container {
            width: 700px;
            margin: auto;
        }

        h2 {
            text-align: center;
        }

        .form-control {
            width: 300px;
            padding: 8px;
            margin-bottom: 10px;
        }

        .btn {
            padding: 8px 20px;
            margin-bottom: 20px;
        }
    </style>
</head>

<body>

<form id="form1" runat="server">

    <div class="container">

        <h2>Student Details</h2>

        <asp:Label ID="lblId"
            runat="server"
            Text="Student ID">
        </asp:Label>
        <br />

        <asp:TextBox ID="txtId"
            runat="server"
            CssClass="form-control">
        </asp:TextBox>

        <br />

        <asp:Label ID="lblName"
            runat="server"
            Text="Student Name">
        </asp:Label>
        <br />

        <asp:TextBox ID="txtName"
            runat="server"
            CssClass="form-control">
        </asp:TextBox>

        <br />

        <asp:Label ID="lblAge"
            runat="server"
            Text="Age">
        </asp:Label>
        <br />

        <asp:TextBox ID="txtAge"
            runat="server"
            CssClass="form-control">
        </asp:TextBox>

        <br />

        <asp:Label ID="lblClass"
            runat="server"
            Text="Class">
        </asp:Label>
        <br />

        <asp:TextBox ID="txtClass"
            runat="server"
            CssClass="form-control">
        </asp:TextBox>

        <br />

        <asp:Button ID="btnAdd"
            runat="server"
            Text="Add Student"
            CssClass="btn"
            OnClick="btnAdd_Click" />

        <br />

        <asp:GridView ID="GridViewStudents"
            runat="server"
            AutoGenerateColumns="true"
            BorderWidth="1"
            CellPadding="8">
        </asp:GridView>

    </div>

</form>

</body>
</html>
