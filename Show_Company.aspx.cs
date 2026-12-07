using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace _3T_Employee
{
    public partial class Show_Company : System.Web.UI.Page
    {
        DataSet ds;
        emp_bl emp;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
       

        void startcon()
        {
            emp = new emp_bl();
            emp.getcon();
        }

        void FillDataList()
        {
            con = emp.getcon();
            da = new SqlDataAdapter("SELECT * FROM Comp_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            DataList1.DataSource = ds;
            DataList1.DataBind();          
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            FillDataList();


        }
    }
}