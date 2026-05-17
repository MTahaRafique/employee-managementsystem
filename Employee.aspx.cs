
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class Employee : System.Web.UI.Page
    {
        // In-memory list to hold employees
        private static List<EmployeeModel> Employees
        {
            get
            {
                if (HttpContext.Current.Application["Employees"] == null)
                    HttpContext.Current.Application["Employees"] = new List<EmployeeModel>();
                return (List<EmployeeModel>)HttpContext.Current.Application["Employees"];
            }
            set { HttpContext.Current.Application["Employees"] = value; }
        }

        // Get departments from Application (shared with Department page)
        private List<string> Departments
        {
            get
            {
                if (HttpContext.Current.Application["Departments"] == null)
                    HttpContext.Current.Application["Departments"] = new List<string>();
                return (List<string>)HttpContext.Current.Application["Departments"];
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDepartments();
                LoadEmployees();
            }
        }

        void LoadDepartments()
        {
            ddlDept.DataSource = Departments;
            ddlDept.DataBind();
            ddlDept.Items.Insert(0, "--Select Dept--");
        }

        void LoadEmployees()
        {
            gvEmployees.DataSource = Employees.Select((emp, index) => new
            {
                EmpID = index + 1,
                emp.Name,
                emp.Email,
                emp.Gender,
                emp.Phone,
                DepartmentName = emp.Department
            }).ToList();
            gvEmployees.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string gender = ddlGender.SelectedValue;
            string phone = txtPhone.Text.Trim();
            string dept = ddlDept.SelectedValue;

            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(dept) || dept == "--Select Dept--")
            {
                lblMsg.Text = "Name and Department are required.";
                return;
            }

            Employees.Add(new EmployeeModel
            {
                Name = name,
                Email = email,
                Gender = gender,
                Phone = phone,
                Department = dept
            });

            txtName.Text = txtEmail.Text = txtPhone.Text = "";
            ddlGender.SelectedIndex = 0;
            ddlDept.SelectedIndex = 0;
            lblMsg.Text = "Employee added.";
            LoadEmployees();
        }

        protected void gvEmployees_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int index = e.RowIndex;
            if (index >= 0 && index < Employees.Count)
            {
                Employees.RemoveAt(index);
            }
            LoadEmployees();
        }

        protected void gvEmployees_RowEditing(object sender, GridViewEditEventArgs e)
        {
            gvEmployees.EditIndex = e.NewEditIndex;
            LoadEmployees();
        }

        protected void gvEmployees_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            gvEmployees.EditIndex = -1;
            LoadEmployees();
        }

        protected void gvEmployees_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int index = e.RowIndex;
            GridViewRow row = gvEmployees.Rows[index];

            string name = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
            string email = ((TextBox)row.Cells[2].Controls[0]).Text.Trim();
            string gender = ((TextBox)row.Cells[3].Controls[0]).Text.Trim();
            string phone = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();

            if (index >= 0 && index < Employees.Count)
            {
                Employees[index].Name = name;
                Employees[index].Email = email;
                Employees[index].Gender = gender;
                Employees[index].Phone = phone;
            }

            gvEmployees.EditIndex = -1;
            LoadEmployees();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }

    // Simple Employee model
    public class EmployeeModel
    {
        public string Name { get; set; }
        public string Email { get; set; }
        public string Gender { get; set; }
        public string Phone { get; set; }
        public string Department { get; set; }
    }
}

