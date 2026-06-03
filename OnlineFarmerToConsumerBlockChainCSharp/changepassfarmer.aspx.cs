using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class changepassfarmer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
/*
        ListItem li = new ListItem();
        li.Text = "PHP";
        li.Selected = true;
        CheckBoxList1.Items.Add(li);
 * 
 * 
 *
*/

        Image1.ImageUrl ="farmerimages/" + Session["Farmerid"].ToString() + "1.jpg";
        Image1.AlternateText = Session["FarmerName"].ToString();
        Image1.DescriptionUrl = "http://en.wikipedia.org/farmer";

        TableCell  tc1 = new TableCell();
        TableRow tr = new TableRow();
        tc1.Text = Session["FarmerId"].ToString();
      //  tc1.BackColor = System.Drawing.Color.Cyan;
        tr.Cells.Add(tc1);
        Table1.Rows.Add(tr);

   /*     if (DateTime.Now.Hour >= 12)
        {
            MultiView1.ActiveViewIndex = 0;
        }
        else
        {
            MultiView1.ActiveViewIndex = 1;
        }
*/
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
       /* int i;
        string s = "";
        for (i = 0; i < CheckBoxList1.Items.Count; i++)
        {
            if (CheckBoxList1.Items[i].Selected == true)
            {
                s = s + CheckBoxList1.Items[i].Text + " ";
            }
        }
*/




        if (CustomValidator1.IsValid == false)
        {
            return;
        }

        try
        {
            if (cls.con.State != ConnectionState.Open) cls.con.Open();

            //String un = TextBox1.Text.Trim().Replace("'", "");
            //          un = un.Replace("--", "");
            //        un = un.Replace(";", "");
            string ps = TextBox1.Text.Trim().Replace("'", "");
            ps = ps.Replace("--", "");
            ps = ps.Replace(";", "");
            string nps = TextBox2.Text.Trim().Replace("'", "");

            cls.cmd.CommandText = "Select Count(*) From farmers Where UserName='" + Session["un"].ToString() + "' and [Password]='" + ps + "'";

            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) > 0)
            {
                cls.cmd.CommandText = "Update farmers Set [Password]='" + nps.ToString() + "' Where UserName='" + Session["un"].ToString() + "'";
                cls.cmd.ExecuteNonQuery();

                Label1.Text = "Password Updated.";
            }
            else
            {
                Label1.Text = "Invalid UserName/Password.";
            }



        }
        catch (Exception ex)
        {
            Label1.Text = "Error!   " + ex.Message;
        }
        finally
        {
            cls.con.Close();
        }
    }
    protected void TextBox1_TextChanged(object sender, EventArgs e)
    {

        
    }
    protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
    {
       
       if (TextBox2.Text.Length < 3)
        {
            args.IsValid = false;
        }
      
    }
    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        
        //Response.Redirect("http://www.yahoo.com");
    }
    protected void ImageButton1_Click(object sender, ImageClickEventArgs e)
    {

    }
}
