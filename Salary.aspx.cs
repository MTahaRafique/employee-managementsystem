
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;

namespace Employee_Management_System
{
    public partial class Salary : System.Web.UI.Page
    {
        private static List<EmployeeModel> Employees
        {
            get
            {
                if (System.Web.HttpContext.Current.Application["Employees"] == null)
                    System.Web.HttpContext.Current.Application["Employees"] = new List<EmployeeModel>();
                return (List<EmployeeModel>)System.Web.HttpContext.Current.Application["Employees"];
            }
        }

        private static List<SalaryModel> Salaries
        {
            get
            {
                if (System.Web.HttpContext.Current.Application["Salaries"] == null)
                    System.Web.HttpContext.Current.Application["Salaries"] = new List<SalaryModel>();
                return (List<SalaryModel>)System.Web.HttpContext.Current.Application["Salaries"];
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadEmployees();
                LoadSalaries();
            }
        }

        void LoadEmployees()
        {
            ddlEmpSalary.Items.Clear();
            ddlEmpSalary.Items.Add(new ListItem("--Select Employee--", "0"));

            foreach (var emp in Employees)
            {
                ddlEmpSalary.Items.Add(new ListItem(emp.Name, emp.Name));
            }
        }

        void LoadSalaries()
        {
            gvSalary.DataSource = Salaries.Select((s, index) => new
            {
                SalaryID = index + 1,
                s.EmpName,
                s.BasicSalary,
                s.Allowance,
                s.Deduction,
                s.NetSalary
            }).ToList();
            gvSalary.DataBind();
        }

        protected void btnSaveSalary_Click(object sender, EventArgs e)
        {
            string empName = ddlEmpSalary.SelectedValue;
            if (empName == "--Select Employee--") { lblMsg.Text = "Select employee"; return; }

            decimal basic = 0, allowance = 0, deduction = 0;
            decimal.TryParse(txtBasic.Text.Trim(), out basic);
            decimal.TryParse(txtAllowance.Text.Trim(), out allowance);
            decimal.TryParse(txtDeduction.Text.Trim(), out deduction);

            decimal net = basic + allowance - deduction;

            Salaries.Add(new SalaryModel
            {
                EmpName = empName,
                BasicSalary = basic,
                Allowance = allowance,
                Deduction = deduction,
                NetSalary = net
            });

            txtBasic.Text = txtAllowance.Text = txtDeduction.Text = "";
            ddlEmpSalary.SelectedIndex = 0;
            lblMsg.Text = "Salary record saved.";

            LoadSalaries();
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("Dashboard.aspx");
        }
    }

    public class SalaryModel
    {
        public string EmpName { get; set; }
        public decimal BasicSalary { get; set; }
        public decimal Allowance { get; set; }
        public decimal Deduction { get; set; }
        public decimal NetSalary { get; set; }
    }

    public class Employeee
    {
        public string Name { get; set; }
        public string Email { get; set; }
        public string Gender { get; set; }
        public string Phone { get; set; }
        public string Department { get; set; }
    }
}
