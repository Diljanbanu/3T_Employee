using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;


namespace _3T_Employee
{
    public partial class Add_Category : System.Web.UI.Page
    {
        string path, fnm;
        DataSet ds;
        emp_bl emp;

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
            path = Path.GetExtension(flpcimg.FileName);

            if (path == ".png" || path == ".jpg")
            {
                fnm = "comp_image/" + flpcimg.FileName;
                flpcimg.SaveAs(Server.MapPath(fnm));
            }
            else
            {
                Response.Write("Please select .png or .jpg file");
            }
        }
        void clear()
        {
            txtcnm.Text = "";
            txtcadd.Text = "";
            txtceml.Text = "";
            txtcmbl.Text = "";
            
        }

        //Paring

        void filltext()
        {
            startcon();
            ds = emp.selectbyID(Convert.ToInt32(ViewState["comp_Id"]));
            //It will return DS
            //Paring

            txtcnm.Text = ds.Tables[0].Rows[0]["comp_Name"].ToString();
            txtcadd.Text = ds.Tables[0].Rows[0]["comp_Address"].ToString();

            txtceml.Text = ds.Tables[0].Rows[0]["comp_Email"].ToString();
            txtcmbl.Text = ds.Tables[0].Rows[0]["comp_Mobile"].ToString();


          
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btncadd_Click(object sender, EventArgs e)
        {
            if (btncadd.Text == "Add Category")
            {
                imageupload();
                emp = new emp_bl();
                emp.getcon();
                emp.insert_comp(txtcnm.Text, txtcadd.Text,txtceml.Text, txtcmbl.Text, fnm);
                clear();
               // fillgrid();
            }
            //else
            //{
            //    startcon();
            //    emp.update(Convert.ToInt32(ViewState["Id"]), txtnm.Text, txteml.Text, gender, drpct.SelectedValue, txtmbl.Text);
            //    clear();
            //    fillgrid();
            //    btnreg.Text = "Save";

            //    //Update code
            //}
        }
    }
}