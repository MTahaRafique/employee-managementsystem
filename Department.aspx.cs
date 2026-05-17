using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class Department : System.Web.UI.Page
    {
        // In-memory list to hold departments
        private static List<string> Departments
        {
            get
            {
                if (HttpContext.Current.Application["Departments"] == null)
                    HttpContext.Current.Application["Departments"] = new List<string>();
                return (List<string>)HttpContext.Current.Application["Departments"];
            }
            set { HttpContext.Current.Application["Departments"] = value; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadDepartments();
        }

        void LoadDepartments()
        {
            gvDepartments.DataSource = Departments.Select((name, index) => new
            {
                DepartmentID = index + 1,
                DepartmentName = name
            }).ToList();
            gvDepartments.DataBind();
        }

        protected void btnAddDept_Click(object sender, EventArgs e)
        {
            string name = txtDeptName.Text.Trim();

            if (string.IsNullOrWhiteSpace(name))
            {
                lblMsg.Text = "Enter department name.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            Departments.Add(name);

            txtDeptName.Text = "";
            lblMsg.Text = "Department added successfully!";
            lblMsg.ForeColor = System.Drawing.Color.Green;

            LoadDepartments();
        }

        protected void gvDepartments_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int index = e.RowIndex;
            if (index >= 0 && index < Departments.Count)
            {
                Departments.RemoveAt(index);
            }
            LoadDepartments();
        }

        protected void gvDepartments_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvDepartments.EditIndex = e.NewEditIndex;
            LoadDepartments();
        }

        protected void gvDepartments_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvDepartments.EditIndex = -1;
            LoadDepartments();
        }

        protected void gvDepartments_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int index = e.RowIndex;
            TextBox txtName = (TextBox)gvDepartments.Rows[index].Cells[1].Controls[0];
            string name = txtName.Text.Trim();

            if (index >= 0 && index < Departments.Count)
            {
                Departments[index] = name;
            }

            gvDepartments.EditIndex = -1;
            LoadDepartments();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }
}
