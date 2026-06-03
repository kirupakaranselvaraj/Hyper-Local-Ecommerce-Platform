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

public partial class CustomerLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btn_save_Click(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open)
        {
            cls.con.Open();
        
        
        }

        if (DropDownList1.SelectedIndex ==1)
        {
            if (Panel1.Visible)
            {
                cls.cmd.CommandText = "select count(*) from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "' and SecurityCode='" + TextBox3.Text + "'";
                if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
                {

                    cls.cmd.CommandText = "Update customers Set Activated=1 where username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "' and SecurityCode='" + TextBox3.Text + "'";

                    cls.cmd.ExecuteNonQuery();
                    Session["un"] = TextBox1.Text;
                    cls.cmd.CommandText = "select CustomerId from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                    Session["CustomerId"] = cls.cmd.ExecuteScalar().ToString();
                    Session["userid"] = cls.cmd.ExecuteScalar().ToString();
                    Session["username"] = TextBox1.Text;
                    Session["ut"] = "customer";
                    cls.con.Close();
                    Response.Redirect("customeroptions.aspx");
                }
                else
                {

                    cls.con.Close();
                    Label4.Text = "Invalid UserName/Password.";

                }
            }
            else
            {

                cls.cmd.CommandText = "select count(*) from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
                {
                    Session["un"] = TextBox1.Text;
                    Session["username"] = TextBox1.Text;

                    Session["ut"] = "customer";
                    cls.cmd.CommandText = "select CustomerId from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                    Session["CustomerId"] = cls.cmd.ExecuteScalar().ToString();
                    Session["userid"] = cls.cmd.ExecuteScalar().ToString();


                    cls.cmd.CommandText = "select Mobile from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                    Session["mobileno"] = cls.cmd.ExecuteScalar().ToString();
                    cls.cmd.CommandText = "select EMailId from Customers where UserName='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";
                    Session["mailid"] = cls.cmd.ExecuteScalar().ToString();

                    cls.con.Close();
                    Response.Redirect("customeroptions.aspx");
                }
                else
                {

                    cls.con.Close();
                    Label4.Text = "Invalid UserName/Password.";

                }
            }
        }
            else
            {
                 cls.cmd.CommandText = "select count(*) from admin where username='" + TextBox1.Text + "' and Password='" + TextBox2.Text + "'";


            if (Convert.ToInt16(cls.cmd.ExecuteScalar().ToString()) > 0)
            {
                Session["un"] = TextBox1.Text;
                Session["ut"] = "admin";
                cls.con.Close();
                Response.Redirect("adminoptions.aspx");
            }
            else
            {

                cls.con.Close();
                Label4.Text = "Invalid UserName/Password.";

            }
            }
        
    }
    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();

        cls.cmd.CommandText = "Select Count(*) From Customers Where username='" + TextBox1.Text + "' and Activated=0";
        if (int.Parse(cls.cmd.ExecuteScalar().ToString()) > 0)
        {
            Panel1.Visible = true;
        }
        else
        {
            Panel1.Visible = false;
        }

    }
}
