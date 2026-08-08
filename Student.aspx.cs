using System;
using System.Data;
using System.Web.UI;

namespace StudentGridViewApp
{
    public partial class Student : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CreateStudentTable();
            }
        }

        private void CreateStudentTable()
        {
            DataTable dt = new DataTable();

            dt.Columns.Add("Student ID");
            dt.Columns.Add("Student Name");
            dt.Columns.Add("Age");
            dt.Columns.Add("Class");

            dt.Rows.Add("1", "Arun", "21", "MCA");
            dt.Rows.Add("2", "Priya", "22", "MCA");
            dt.Rows.Add("3", "Kumar", "23", "BCA");

            ViewState["StudentTable"] = dt;

            GridViewStudents.DataSource = dt;
            GridViewStudents.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            DataTable dt;

            if (ViewState["StudentTable"] != null)
            {
                dt = (DataTable)ViewState["StudentTable"];
            }
            else
            {
                dt = new DataTable();

                dt.Columns.Add("Student ID");
                dt.Columns.Add("Student Name");
                dt.Columns.Add("Age");
                dt.Columns.Add("Class");
            }

            DataRow row = dt.NewRow();

            row["Student ID"] = txtId.Text;
            row["Student Name"] = txtName.Text;
            row["Age"] = txtAge.Text;
            row["Class"] = txtClass.Text;

            dt.Rows.Add(row);

            ViewState["StudentTable"] = dt;

            GridViewStudents.DataSource = dt;
            GridViewStudents.DataBind();

            txtId.Text = "";
            txtName.Text = "";
            txtAge.Text = "";
            txtClass.Text = "";
        }
    }
}
