using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class adminlogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_save_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open)
        {
            cls.con.Open();
        }

        if (DropDownList1.SelectedIndex == 0)
        {
            cls.cmd.CommandText = "select count(*) from admin where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";


            if (int.Parse (cls.cmd.ExecuteScalar().ToString()) >0)
            {
                Session["un"] = tb_userName.Text;
                Session["username"] = tb_userName.Text;
                Session["ut"] = "admin";
                Session["usertype"] = "admin";
                cls.con.Close();
                Response.Redirect("adminoptions.aspx");
            }
            else
            {

                //cls.con.Close();
                lbl_error.Text = "Invalid UserName/Password.";

            }
        }
        else if (DropDownList1.SelectedIndex ==1)
        {

            cls.cmd.CommandText = "select count(*) from farmers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "' and activated=1";
            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString())== 0)
            {
               // cls.con.Close();
                lbl_error.Text = "User Not Found (Or Not Activated).";
                return;
            }


            cls.cmd.CommandText = "select count(*) from farmers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";


            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
            {
                cls.cmd.CommandText = "select farmerid from farmers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";
                Session["farmerid"] = cls.cmd.ExecuteScalar().ToString();
                Session["un"] = tb_userName.Text;
                Session["username"] = tb_userName.Text;
                Session["ut"] = "farmer";
                Session["usertype"] = "farmer";
                cls.cmd.CommandText = "select farmername from farmers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";
                if (cls.cmd.ExecuteScalar() != null)
                {
                    Session["FarmerName"] = cls.cmd.ExecuteScalar().ToString();
                }
                cls.con.Close();
                Response.Redirect("farmeroptions.aspx");
            }
            else
            {

               // cls.con.Close();
                lbl_error.Text = "Invalid UserName/Password.";

            }
        }
        else if (DropDownList1.SelectedIndex == 2)
        {

            cls.cmd.CommandText = "select count(*) from shopkeepers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "' and activated=1";
            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) == 0)
            {
                // cls.con.Close();
                lbl_error.Text = "User Not Found (Or Not Activated).";
                return;
            }

            cls.cmd.CommandText = "select count(*) from shopkeepers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";


            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
            {
                cls.cmd.CommandText = "select shopkeeperid from shopkeepers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";
                Session["shopkeeperid"] = cls.cmd.ExecuteScalar().ToString();
                Session["un"] = tb_userName.Text;
                Session["username"] = tb_userName.Text;
                Session["ut"] = "shopkeeper";
                Session["usertype"] = "shopkeeper";
                cls.con.Close();
                Response.Redirect("shopkeeperoptions.aspx");
            }
            else
            {

              //  cls.con.Close();
                lbl_error.Text = "Invalid UserName/Password.";

            }
        }
        else if (DropDownList1.SelectedIndex == 3)
        {




            cls.cmd.CommandText = "select customerid from customers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";

            cls.cmd.CommandText = "select count(*) from customers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";


            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
            {
                cls.cmd.CommandText = "select customerid from customers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";
                Session["customerid"] = cls.cmd.ExecuteScalar().ToString();
                cls.cmd.CommandText = "select city from customers where username='" + tb_userName.Text + "' and Password='" + tb_passWord.Text + "'";
                Session["city"] = cls.cmd.ExecuteScalar().ToString();
                Session["un"] = tb_userName.Text;
                Session["username"] = tb_userName.Text;
                Session["ut"] = "customer";
                Session["usertype"] = "customer";
               // cls.con.Close();
                Response.Redirect("customeroptions.aspx");
            }
            else
            {

               // cls.con.Close();
                lbl_error.Text = "Invalid UserName/Password.";

            }
        }
      
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
