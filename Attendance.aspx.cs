
using Employee_Management_System;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class Attendance : System.Web.UI.Page
    {
        // In-memory storage for attendance
        static DataTable dtAttendance;
        static int nextId = 1;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEmployees();                // Load employees dynamically
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                InitializeAttendanceTable();    // Setup attendance table
                BindGrid();                      // Bind attendance grid
            }
        }

        void LoadEmployees()
        {
            ddlEmployee.Items.Clear();
            ddlEmployee.Items.Add(new ListItem("--Select Employee--", "0"));

            // Get employees from Employee page's Application list
            var employees = HttpContext.Current.Application["Employees"] as List<EmployeeModel>;
            if (employees != null)
            {
                foreach (var emp in employees)
                {
                    ddlEmployee.Items.Add(new ListItem(emp.Name, emp.Name)); // use Name as value
                }
            }
        }

        void InitializeAttendanceTable()
        {
            if (dtAttendance == null)
            {
                dtAttendance = new DataTable();
                dtAttendance.Columns.Add("ID", typeof(int));
                dtAttendance.Columns.Add("Name", typeof(string));
                dtAttendance.Columns.Add("AttDate", typeof(DateTime));
                dtAttendance.Columns.Add("Status", typeof(string));
            }
        }

        void BindGrid()
        {
            gvAttendance.DataSource = dtAttendance;
            gvAttendance.DataBind();
        }

        protected void btnMark_Click(object sender, EventArgs e)
        {
            string empName = ddlEmployee.SelectedValue;
            if (empName == "--Select Employee--") { lblMsg.Text = "Select employee"; return; }

            DateTime date;
            if (!DateTime.TryParse(txtDate.Text, out date)) { lblMsg.Text = "Enter valid date"; return; }

            string status = ddlStatus.SelectedValue;

            // Prevent duplicate attendance
            foreach (DataRow row in dtAttendance.Rows)
            {
                if ((string)row["Name"] == empName && ((DateTime)row["AttDate"]).Date == date.Date)
                {
                    lblMsg.Text = "Attendance for this employee on this date already exists.";
                    return;
                }
            }

            DataRow newRow = dtAttendance.NewRow();
            newRow["ID"] = nextId++;
            newRow["Name"] = empName;
            newRow["AttDate"] = date;
            newRow["Status"] = status;
            dtAttendance.Rows.Add(newRow);

            lblMsg.Text = "Attendance saved.";
            BindGrid();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}
