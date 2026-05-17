<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Department.aspx.cs" Inherits="Employee_Management_System.Department" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Department Management</title>
    <style>
        /* Body & Background */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: linear-gradient(135deg, #0d1117, #1a1a1a); /* Dark gradient */
            color: #ffffff;
        }

        /* Page Header */
        h2 {
            font-size: 28px;
            color: #00F0A8;
            text-align: center;
            margin-bottom: 30px;
            text-shadow: 1px 1px 4px rgba(0,0,0,0.5);
        }

        /* Buttons */
        .btn {
            background-color: #00F0A8;
            border: none;
            color: #121212;
            font-weight: bold;
            padding: 8px 16px;
            border-radius: 10px;
            cursor: pointer;
            transition: all 0.3s ease;
            margin: 5px 0;
        }

        .btn:hover {
            background-color: #00C79C;
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 6px 20px rgba(0,255,168,0.5);
        }

        /* TextBox styling */
        input[type="text"], asp\:TextBox {
            padding: 8px 12px;
            border-radius: 8px;
            border: 1px solid #00F0A8;
            background-color: #121212;
            color: #ffffff;
            margin-right: 10px;
            min-width: 200px;
        }

        /* GridView styling */
        #<%= gvDepartments.ClientID %> {
            width: 60%;
            border-collapse: collapse;
            margin: 20px auto;
            background-color: #1f1f1f;
            box-shadow: 0 6px 20px rgba(0,0,0,0.7);
            border-radius: 12px;
            overflow: hidden;
        }

        #<%= gvDepartments.ClientID %> th {
            background-color: #00F0A8;
            color: #121212;
            padding: 10px;
            text-align: left;
        }

        #<%= gvDepartments.ClientID %> td {
            padding: 10px;
            border-bottom: 1px solid #2a2a2a;
        }

        #<%= gvDepartments.ClientID %> tr:hover {
            background-color: #00C79C;
            color: #121212;
            transition: 0.3s;
        }

        /* Success message label */
        #<%= lblMsg.ClientID %> {
            font-weight: bold;
            color: #00F0A8;
            text-align: center;
            display: block;
            margin-bottom: 15px;
        }

        /* Responsive */
        @media (max-width: 800px) {
            #<%= gvDepartments.ClientID %> {
                width: 100%;
            }

            input[type="text"], .btn {
                width: 100%;
                margin-bottom: 10px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">

        <h2>Department Management</h2>

        <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>
        <br /><br />

        Add Department:
        <asp:TextBox ID="txtDeptName" runat="server" />
        <asp:Button ID="btnAddDept" runat="server" Text="Add" CssClass="btn"
            OnClick="btnAddDept_Click" />

        <br /><br />

        <asp:GridView ID="gvDepartments" runat="server"
            AutoGenerateColumns="False"
            DataKeyNames="DepartmentID"
            OnRowDeleting="gvDepartments_RowDeleting"
            OnRowEditing="gvDepartments_RowEditing"
            OnRowCancelingEdit="gvDepartments_RowCancelingEdit"
            OnRowUpdating="gvDepartments_RowUpdating">

            <Columns>
                <asp:BoundField DataField="DepartmentID" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="DepartmentName" HeaderText="Department Name" />
                <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
            </Columns>

        </asp:GridView>

        <br />
        <asp:Button ID="btnBack" runat="server" Text="Back"
            CssClass="btn" OnClick="btnBack_Click" />

    </form>
</body>
</html>
