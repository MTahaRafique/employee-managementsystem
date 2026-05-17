<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Attendance.aspx.cs" Inherits="Employee_Management_System.Attendance" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Attendance Module</title>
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
        .attendance-form {
            background-color: #1f1f1f;
            padding: 25px 20px;
            border-radius: 15px;
            max-width: 700px;
            margin: 0 auto 30px auto;
            display: flex;
            flex-wrap: wrap;
            gap: 15px;
            align-items: center;
        }
        input[type="text"], select, asp\:DropDownList {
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
        }
        #<%= gvAttendance.ClientID %> {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: #1f1f1f;
        }
        #<%= gvAttendance.ClientID %> th {
            background-color: #00F0A8;
            color: #121212;
            padding: 10px;
            text-align: left;
        }
        #<%= gvAttendance.ClientID %> td {
            padding: 10px;
            border-bottom: 1px solid #2a2a2a;
        }
        #<%= gvAttendance.ClientID %> tr:hover {
            background-color: #00C79C;
            color: #121212;
        }
        @media (max-width: 800px) {
            .attendance-form { flex-direction: column; }
            input[type="text"], select, asp\:DropDownList { width: 100%; }
            .btn { width: 100%; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Attendance</h2>
        <asp:Label ID="lblMsg" runat="server" Text="" />
        <div class="attendance-form">
            Employee:
            <asp:DropDownList ID="ddlEmployee" runat="server" />
            Date:
            <asp:TextBox ID="txtDate" runat="server" Text='<%# DateTime.Now.ToString("yyyy-MM-dd") %>' />
            Status:
            <asp:DropDownList ID="ddlStatus" runat="server">
                <asp:ListItem Text="Present" />
                <asp:ListItem Text="Absent" />
            </asp:DropDownList>
            <asp:Button ID="btnMark" runat="server" Text="Mark Attendance" CssClass="btn" OnClick="btnMark_Click" />
        </div>
        <hr />
        <asp:GridView ID="gvAttendance" runat="server" AutoGenerateColumns="False">
            <Columns>
                <asp:BoundField DataField="ID" HeaderText="ID" />
                <asp:BoundField DataField="Name" HeaderText="Employee" />
                <asp:BoundField DataField="AttDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                <asp:BoundField DataField="Status" HeaderText="Status" />
            </Columns>
        </asp:GridView>
        <br />
        <asp:Button ID="btnBack" runat="server" Text="Back to Dashboard" CssClass="btn" OnClick="btnBack_Click" />
    </form>
</body>
</html>
