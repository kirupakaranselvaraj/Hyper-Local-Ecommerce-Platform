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

public partial class BrickType : System.Web.UI.Page
{
   
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From BrickType where BrickTypeCode='" + txtBrickCode.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                lblErrorMessage.Text = "Brick Type Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into BrickType values('" + txtBrickCode.Text + "','" + txtBrickTypeName.Text + "')";
            cls.cmd.ExecuteNonQuery();
            lblErrorMessage.Text = "Brick Type Details Saved";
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
    protected void Button2_Click(object sender, EventArgs e)
    {

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
           
                if (cls.con.State != ConnectionState.Open) cls.con.Open();
                cls.cmd.CommandText = "Select BrickTypeCode From BrickType";
                SqlDataReader r = cls.cmd.ExecuteReader();
                DropDownList2.Items.Add("Select");
                while (r.Read())
                {
                    DropDownList2.Items.Add(r[0].ToString());
                }
                r.Close();
                cls.con.Close();



                //    fill();
            
            fill();
        }
    }

    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From BrickType where BrickTypeCode='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Brick Type Record Deleted.";
        else
            lblErrorMessage.Text = "Brick Type Record Not Deleted.";
        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);
    }
}
