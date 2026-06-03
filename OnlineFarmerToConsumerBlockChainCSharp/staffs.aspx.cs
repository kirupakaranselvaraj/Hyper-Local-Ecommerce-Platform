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

public partial class staffs : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            fill();
            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select StaffCode From Staff";
            SqlDataReader r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Add("Select");
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
            }
            r.Close();
            //cls.con.Close();

        }
    }
    void fill()
    {
        SqlDataSource1.DataBind();
        GridView1.DataBind();
        SqlDataSource2.DataBind();
        /*DataTable dt = new DataTable();
        cls.cmd.CommandText = "Select * From BrickType";
        dt.Rows.Clear();
        cls.da.Fill(dt);
        GridView1.DataSource = dt;
        GridView1.DataBind();*/
    }

    protected void Button1_Click1(object sender, EventArgs e)
    {
if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From Staff where StaffCode='" + txtStaffCode.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                lblErrorMessage.Text = "Staff Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into Staff values('" + txtStaffCode.Text + "','" + txtStaffName.Text + "','" + txtAddress.Text + "','" + ddlGender.SelectedItem.Text + "','" + ddlDesig.SelectedItem.Text + "','" + ddlDept.SelectedItem.Text + "'," + txtSalary.Text +  ",'" + txtMobilenumber.Text  +"')";
            cls.cmd.ExecuteNonQuery();
            lblErrorMessage.Text = "Staff Details Saved.";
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
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Staff where StaffCode='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Staff Record Deleted.";
        else
            lblErrorMessage.Text = "Staff Record Not Deleted.";

        SqlDataSource2.SelectCommand = "Select StaffCode From Staff";
        SqlDataSource2.DataBind();
        DropDownList2.DataBind();

        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);
    }
}
