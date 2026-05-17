
using System;
using System.Web.UI;

namespace Employee_Management_System
{
    public partial class login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            this.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string Username = TextBox1.Text.Trim();
            string password = TextBox2.Text.Trim();

            // --- FIXED ADMIN LOGIN ---
            if (Username == "admin" && password == "12345")
            {
                Response.Redirect("Dashboard.aspx");
            }
            else
            {
                lblError.Text = "Invalid username or password";
            }
        }
    }
}