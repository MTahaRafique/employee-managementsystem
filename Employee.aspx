<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Employee.aspx.cs" Inherits="Employee_Management_System.Employee" %>

 <!DOCTYPE html>
<html>
<head runat="server">
    <title>Employee Details</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #0d1117, #1a1a1a);
            color: #ffffff;
        }

        h2 {
            font-size: 28px;
            color: #00F0A8;
            text-align: center;
            margin-bottom: 30px;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.5);
        }

        .employee-form {
            background-color: #1f1f1f;
            padding: 20px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.7);
            max-width: 800px;
            margin: 0 auto 30px auto;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }

        input[type="text"], select, asp\:TextBox, asp\:DropDownList {
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid #00F0A8;
            background-color: #121212;
            color: #ffffff;
            flex: 1;
            min-width: 120px;
        }

        .btn {
            background-color: #00F0A8;
            border: none;
            color: #121212;
            font-weight: bold;
            padding: 10px 18px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 10px;
        }

        .btn:hover {
            background-color: #00C79C;
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 6px 20px rgba(0,255,168,0.5);
        }

        #<%= gvEmployees.ClientID %> {
            width: 90%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #1f1f1f;
            box-shadow: 0 6px 20px rgba(0,0,0,0.7);
            border-radius: 12px;
            overflow: hidden;
            margin-left: auto;
            margin-right: auto;
        }

        #<%= gvEmployees.ClientID %> th {
            background-color: #00F0A8;
            color: #121212;
            padding: 10px;
            text-align: left;
        }

        #<%= gvEmployees.ClientID %> td {
            padding: 10px;
            border-bottom: 1px solid #2a2a2a;
        }

        #<%= gvEmployees.ClientID %> tr:hover {
            background-color: #00C79C;
            color: #121212;
            transition: 0.3s;
        }

        #<%= lblMsg.ClientID %> {
            font-weight: bold;
            color: #00F0A8;
            text-align: center;
            display: block;
            margin-bottom: 15px;
        }

        @media (max-width: 900px) {
            .employee-form {
                flex-direction: column;
            }

            input[type="text"], select, asp\:TextBox, asp\:DropDownList, .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Employee Details</h2>

        <asp:Label ID="lblMsg" runat="server" Text="" />

        <div class="employee-form">
            <asp:TextBox ID="txtName" runat="server" Placeholder="Full Name" />
            <asp:TextBox ID="txtEmail" runat="server" Placeholder="Email" />
            <asp:DropDownList ID="ddlGender" runat="server">
                <asp:ListItem Text="Male" />
                <asp:ListItem Text="Female" />
            </asp:DropDownList>
            <asp:TextBox ID="txtPhone" runat="server" Placeholder="Phone" />
            Department:
            <asp:DropDownList ID="ddlDept" runat="server" />
            <asp:Button ID="btnAdd" runat="server" Text="Add Employee" CssClass="btn" OnClick="btnAdd_Click" />
        </div>

        <hr />

        <asp:GridView ID="gvEmployees" runat="server" AutoGenerateColumns="False" DataKeyNames="EmpID"
            OnRowDeleting="gvEmployees_RowDeleting"
            OnRowEditing="gvEmployees_RowEditing"
            OnRowCancelingEdit="gvEmployees_RowCancelingEdit"
            OnRowUpdating="gvEmployees_RowUpdating">
            <Columns>
                <asp:BoundField DataField="EmpID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="Name" HeaderText="Name" />
                <asp:BoundField DataField="Email" HeaderText="Email" />
                <asp:BoundField DataField="Gender" HeaderText="Gender" />
                <asp:BoundField DataField="Phone" HeaderText="Phone" />
                <asp:BoundField DataField="DepartmentName" HeaderText="Department" ReadOnly="True" />
                <asp:CommandField ShowEditButton="True" EditText="Edit" />
                <asp:CommandField ShowDeleteButton="True" DeleteText="Delete" />
            </Columns>
        </asp:GridView>

        <br />
        <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn" OnClick="btnBack_Click" />
    </form>
</body>
</html>


