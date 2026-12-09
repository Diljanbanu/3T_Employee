using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace _3T_Employee
{
    public partial class Add_Products : System.Web.UI.Page
    {
        string path, fnm;
        
        emp_bl emp;

        SqlConnection con; //For connection with database
        SqlDataAdapter da; // Run time container
        DataSet ds; // Run time container to store data
        SqlCommand cmd; //insert, update, delete, select command

        void startcon()
        {
            emp = new emp_bl();
            emp.getcon();
        }
        //void fillgrid()
        //{
        //    startcon();
        //    GridView1.DataSource = emp.select();
        //    GridView1.DataBind();
        //}

        void imageupload()
        {
            path = Path.GetExtension(flpProdImg.FileName);

            if (path == ".png" || path == ".jpg")
            {
                fnm = "products_upload/" + flpProdImg.FileName;
                flpProdImg.SaveAs(Server.MapPath(fnm));
            }
            else
            {
                Response.Write("Please select .png or .jpg file");
            }
        }

        void fillcombo()
        {
            con=emp.getcon();
            da=new SqlDataAdapter("SELECT * FROM Comp_tbl", con);
            ds=new DataSet();
            da.Fill(ds);
            for(int i=0;i<ds.Tables[0].Rows.Count;i++)
            {
                drpcomp.Items.Add(ds.Tables[0].Rows[i]["Comp_Name"].ToString());
            }

        }

        void clear()
        {
            txtpnm.Text = "";
            txtpc.Text = "";
            txtceml.Text = "";
            txtcmbl.Text = "";

        }
        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            fillcombo();

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Button1.Text == "Add Products")
            {
                imageupload();
                emp = new emp_bl();
                emp.getcon();
                emp.insert_comp(txtcnm.Text, txtcadd.Text, txtceml.Text, txtcmbl.Text, fnm);
                clear();
            }
    }
}