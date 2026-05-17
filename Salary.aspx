<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Salary.aspx.cs" Inherits="Employee_Management_System.Salary" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Salary</title>
    <style>
        body { font-family: 'Segoe UI', sans-serif; margin: 0; padding: 20px; background: linear-gradient(135deg, #0d1117, #1a1a1a); color: #ffffff; }
        h2 { font-size: 28px; color: #00F0A8; text-align: center; margin-bottom: 30px; }
        .salary-form { background-color: #1f1f1f; padding: 20px; border-radius: 15px; max-width: 900px; margin: 0 auto 30px auto; display: flex; flex-wrap: wrap; gap: 10px; align-items: center; }
        input[type="text"], select, .btn { padding: 8px 12px; border-radius: 8px; border: 1px solid #00F0A8; background-color: #121212; color: #ffffff; flex: 1; min-width: 120px; }
        .btn { background-color: #00F0A8; border: none; color: #121212; font-weight: bold; padding: 10px 18px; border-radius: 10px; cursor: pointer; margin-top: 10px; }
        .btn:hover { background-color: #00C79C; transform: scale(1.05); }
        #gvSalary { width: 90%; border-collapse: collapse; margin-top: 20px; background-color: #1f1f1f; margin-left: auto; margin-right: auto; }
        #gvSalary th { background-color: #00F0A8; color: #121212; padding: 10px; text-align: left; }
        #gvSalary td { padding: 10px; border-bottom: 1px solid #2a2a2a; }
        #gvSalary tr:hover { background-color: #00C79C; color: #121212; transition: 0.3s; }
        #lblMsg { font-weight: bold; color: #00F0A8; text-align: center; display: block; margin-bottom: 15px; }
        @media (max-width: 900px) { .salary-form { flex-direction: column; } input[type="text"], select, .btn { width: 100%; margin-bottom: 10px; } }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Salary Details</h2>

        <asp:Label ID="lblMsg" runat="server" Text="" />

        <div class="salary-form">
            Employee:
            <asp:DropDownList ID="ddlEmpSalary" runat="server" />
            Basic Salary:
            <asp:TextBox ID="txtBasic" runat="server" />
            Allowance:
            <asp:TextBox ID="txtAllowance" runat="server" />
            Deduction:
            <asp:TextBox ID="txtDeduction" runat="server" />
            <asp:Button ID="btnSaveSalary" runat="server" Text="Save Salary" CssClass="btn" OnClick="btnSaveSalary_Click" />
        </div>

        <hr />

        <asp:GridView ID="gvSalary" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="SalaryID" HeaderText="ID" />
                <asp:BoundField DataField="EmpName" HeaderText="Employee" />
                <asp:BoundField DataField="BasicSalary" HeaderText="Basic" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="Allowance" HeaderText="Allowance" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="Deduction" HeaderText="Deduction" DataFormatString="{0:N2}" />
                <asp:BoundField DataField="NetSalary" HeaderText="Net Salary" DataFormatString="{0:N2}" />
            </Columns>
        </asp:GridView>

        <br />
        <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn" OnClick="btnBack_Click" />
    </form>
</body>
</html>
