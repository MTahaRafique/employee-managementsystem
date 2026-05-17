<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Employee_Management_System.login" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', sans-serif;
        background: #EDEDED; /* light grey sides */
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    /* TOP GREEN HEADER */
   /* TOP GREEN HEADER — FIXED HEIGHT */
.top-bar {
    width: 100%;
    height: 220px;       /* reduced height */
    background: #009879;
    position: absolute;
    top: 0;
    left: 0;
    border-bottom-left-radius: 20px;
    border-bottom-right-radius: 20px;
}

/* LOGIN CARD — FIXED SPACING FROM TOP */
.login-card {
    width: 480px;
    background: #ffffff;
    padding: 45px 40px;
    border-radius: 15px;
    box-shadow: 0px 6px 25px rgba(0,0,0,0.15);
    text-align: center;

    margin-top: 160px;     /* increased so it sits below green bar */
    z-index: 5;            /* ensures card stays in front */
    position: relative;
}


    .login-card h2 {
        font-size: 26px;
        font-weight: bold;
        color: #333;
        margin-top: 10px;
        margin-bottom: 30px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    /* Purple User Icon */
    .login-card h2 i {
        color: #4B0082;
        font-size: 30px;
    }

    /* LABELS */
    label {
        font-weight: bold;
        font-size: 13px;
        color: #333;
        display: block;
        text-align: left;
        margin-bottom: 5px;
    }

    .input-box {
        width: 100%;
        margin-bottom: 20px;
    }

    /* TEXTBOX STYLE */
    .input-box input {
        width: 100%;
        padding: 12px;
        border: 1px solid #CFCFCF;
        border-radius: 8px;
        background: #fff;
        font-size: 16px;
        color: #333;
    }

    /* Forgot Password */
    .forgot a {
        color: #009879;
        font-size: 14px;
        text-decoration: none;
    }

    .forgot a:hover {
        text-decoration: underline;
    }

    /* Sign In Button */
    .btn-login {
        width: 100%;
        padding: 14px;
        background: #009879;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 17px;
        font-weight: bold;
        cursor: pointer;
        margin-top: 25px;
    }

    .btn-login:hover {
        background: #007f66;
        transition: 0.2s;
    }

    /* Validation text */
    .validator, #lblError {
        color: red;
        font-size: 13px;
        display: block;
        margin-top: 5px;
        text-align: left;
    }

</style>

</head>

<body>

    <div class="top-bar"></div>

    <form id="form1" runat="server">
        <div class="login-card">
             <div class="header">
     Employee Management System 
 </div>
            <h1><i class="fa fa-user"></i>👤Sign In</h1>

            <div class="input-box">
                <label>USERNAME</label>
                <asp:TextBox ID="TextBox1" runat="server" Placeholder="Username"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server"
                    ControlToValidate="TextBox1" ErrorMessage="Username is required"
                    CssClass="validator"></asp:RequiredFieldValidator>
            </div>

            <div class="input-box">
                <label>PASSWORD</label>
                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" Placeholder="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server"
                    ControlToValidate="TextBox2" ErrorMessage="Password is required"
                    CssClass="validator"></asp:RequiredFieldValidator>
            </div>
            <asp:Label ID="lblError" runat="server"></asp:Label>

            <asp:Button ID="Button1" runat="server" Text="SIGN IN" CssClass="btn-login" OnClick="Button1_Click" />

        </div>
        

    </form>

</body>
</html>
