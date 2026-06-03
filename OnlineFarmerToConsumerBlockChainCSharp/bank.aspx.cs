using System;
using System.Data;
using System.Data.SqlClient ;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class bank : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
          
                if (cls.con.State != ConnectionState.Open) cls.con.Open();
                cls.cmd.CommandText = "Select BankCode From Bank";
                SqlDataReader r = cls.cmd.ExecuteReader();
                DropDownList1.Items.Add("Select");
                while (r.Read())
                {
                    DropDownList1.Items.Add(r[0].ToString());
                }
                r.Close();
                cls.con.Close();
            
         

            fill();
        }
    }
    void fill()
    {
        SqlDataSource1.DataBind();
        GridView1.DataBind();
        /*DataTable dt = new DataTable();
        cls.cmd.CommandText = "Select * From BrickType";
        dt.Rows.Clear();
        cls.da.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();*/
    }
    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From bank where bankcode='" + t1.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                lblErrorMessage.Text = "Bank Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into bank values('" + t1.Text + "','" + t2.Text + "','" + t3.Text + "','" + t4.Text + "','" + t5.Text + "','" + d1.SelectedItem.Text + "','" + t6.Text + "','" + t7.Text + "')";
            cls.cmd.ExecuteNonQuery();
            lblErrorMessage.Text = "Bank Details Saved";
            fill();
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }




    }
    protected void btnClear_Click(object sender, EventArgs e)
    {
        
    }
    protected void Button4_Click(object sender, EventArgs e)
    {

        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From bank where bankcode='" + DropDownList1.SelectedItem.Text + "'";
        if(cls.cmd.ExecuteNonQuery()>0)
   lblErrorMessage.Text ="Bank Record Deleted.";
        else
    lblErrorMessage.Text = "Bank Record Not Deleted.";
DropDownList1.Items.RemoveAt(DropDownList1.SelectedIndex);

    }
}
