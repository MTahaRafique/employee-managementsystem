<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="Employee_Management_System.Dashboard" %>

<!DOCTYPE html>
<html>
<head runat="server">
    <title>Employee Management System</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
    <style>
        /* BODY & HEADER remain same as your green theme */
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #0f1f1b, #1f2f27); /* dark green background */
            color: #c0f0d6; /* light green text */
            transition: all 0.5s ease;
        }

        .header {
            background: linear-gradient(90deg, #00F0A8, #00C79C);
            color: #121212;
            font-size: 36px;
            font-weight: bold;
            text-align: center;
            padding: 30px 0;
            box-shadow: 0 6px 20px rgba(0,0,0,0.5);
            border-bottom-left-radius: 15px;
            border-bottom-right-radius: 15px;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.5);
            position: relative;
            overflow: hidden;
        }

            .header::after {
                content: '';
                position: absolute;
                top: 0;
                left: -75%;
                width: 50%;
                height: 100%;
                background: linear-gradient(120deg, rgba(255,255,255,0.15), rgba(255,255,255,0.4), rgba(255,255,255,0.15));
                transform: skewX(-25deg);
                animation: shine 3s infinite;
            }

        @keyframes shine {
            0% {
                left: -75%;
            }

            100% {
                left: 125%;
            }
        }

        .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
            margin: 60px auto;
            max-width: 1000px;
        }

        /* DARK THEME BUTTONS */
        .btn {
            background-color: #1b1b1b; /* dark button background */
            color: #00F0A8; /* neon green text to match theme */
            border: 2px solid #00C79C; /* border highlights hover color */
            padding: 30px 40px;
            font-size: 18px;
            font-weight: 600;
            border-radius: 20px;
            cursor: pointer;
            transition: all 0.4s ease;
            min-width: 220px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0,0,0,0.8);
            display: flex;
            flex-direction: column;
            align-items: center;
        }

            .btn i {
                font-size: 50px;
                margin-bottom: 15px;
                color: #00F0A8;
                transition: all 0.4s ease;
            }

            .btn:hover {
                background-color: #00C79C; /* hover turns neon green */
                color: #121212;
                transform: translateY(-7px) scale(1.05);
                box-shadow: 0 12px 35px rgba(0,255,168,0.5);
                border-color: #00F0A8;
            }

                .btn:hover i {
                    color: #121212;
                }

        @media (max-width: 800px) {
            .container {
                flex-direction: column;
                gap: 25px;
            }

            .btn {
                width: 80%;
            }
        }
    </style>


</head>
<body>

    <form id="form1" runat="server">

        <div class="header">
            Employee Management System 
        </div>

        <div class="container">

            <asp:Button ID="btnEmployee" runat="server" CssClass="btn" Text="&#xf007; Employee"
                OnClick="btnEmployee_Click" />

            <asp:Button ID="btnDepartment" runat="server" CssClass="btn" Text="&#xf1ad; Department"
                OnClick="btnDepartment_Click" />

            <asp:Button ID="btnAttendance" runat="server" CssClass="btn" Text="&#xf133; Attendance"
                OnClick="btnAttendance_Click" />

            <asp:Button ID="btnSalary" runat="server" CssClass="btn" Text="&#xf0d6; Salary"
                OnClick="btnSalary_Click" />

          <%--  <asp:Button ID="btnReports" runat="server" CssClass="btn" Text="&#xf201; Reports"
                OnClick="btnReports_Click" />--%>

        </div>

    </form>
</body>
</html>
