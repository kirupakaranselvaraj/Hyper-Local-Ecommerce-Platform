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

public partial class vehicle : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {

            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select VehicleID From Vehicle";
            SqlDataReader r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Add("Select");
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
            }
            r.Close();
          //  cls.con.Close();



        //    fill();
        }
    }
    protected void Button1_Click1(object sender, EventArgs e)
    {
    if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select count(*) From Vehicle where VehicleID='" + txtVehicleId.Text + "'";

        try
        {
            if (int.Parse(cls.cmd.ExecuteScalar().ToString()) == 1)
            {
                lblErrorMessage.Text = "Vehicle Code already found";
                return;
            }
            cls.cmd.CommandText = "insert into Vehicle values('" + txtVehicleId.Text + "','" + txtDesc.Text + "','" + DropDownList1.SelectedItem.Text + "','" + TextBox1.Text + "','" + txtRemarks.Text + "')";
            cls.cmd.ExecuteNonQuery();
            lblErrorMessage.Text = "Vehicle Details Saved.";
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
    protected void Button2_Click1(object sender, EventArgs e)
    {

    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Vehicle where VehicleId='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Vehicle Record Deleted.";
        else
            lblErrorMessage.Text = "Vehicle Record Not Deleted.";
    }
}
