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

public partial class BrickItems : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Page.IsPostBack == false)
        {
            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select BrickTypeCode From BrickType";
            SqlDataReader r;
            r = cls.cmd.ExecuteReader();
            while (r.Read())
            {
                D1.Items.Add(r[0].ToString());
            }
            r.Close();
            fill();

            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select BrickCode From Brick";
            r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Add("Select");
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
            }
            r.Close();
          //  cls.con.Close();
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
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From Brick where BrickCode='" + TextBox1.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                Label5.Text = "Brick Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into Brick values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + D1.SelectedItem.Text + "','" + TextBox3.Text +"')";
            cls.cmd.ExecuteNonQuery();
            Label5.Text = "Brick Details Saved";
            fill();
        }
        catch (Exception ex)
        {
            Label5.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }
    }
   
    protected void Button3_Click(object sender, EventArgs e)
    {
        Response.Redirect("adminoptions.aspx");
    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Brick where BrickCode='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            Label5.Text = "Brick Record Deleted.";
        else
            Label5.Text = "Brick Record Not Deleted.";
        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);
    }
}
