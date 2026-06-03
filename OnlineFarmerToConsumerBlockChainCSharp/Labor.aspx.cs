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

public partial class Labor: System.Web.UI.Page
{
    protected void Button2_Click(object sender, EventArgs e)
    {

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From Labor where LaborCode='" + txtLaborCode.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                lblErrorMessage.Text = "Labor Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into Labor values('" + txtLaborCode.Text + "','" + txtLaborName.Text + "'," + txtAge.Text + ",'" + txtAddress.Text + "','" + txtPhone.Text + "','" + txtSalary.Text + "')";
            cls.cmd.ExecuteNonQuery();
            lblErrorMessage.Text = "Labor Details Saved.";

        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }


        SqlDataSource1.SelectCommand = "Select * from Labor";
        SqlDataSource1.DataBind();

    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            //fill();
            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select LaborCode From Labor";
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
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Labor where LaborCode='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Labor Record Deleted.";
        else
            lblErrorMessage.Text = "Labor Record Not Deleted.";
        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);

    }
}
