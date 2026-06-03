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

public partial class Expense : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {

            if (cls.con.State != ConnectionState.Open) cls.con.Open();

            cls.cmd.CommandText = "Select max(Refno) From Expense";

            int acode;
            if (cls.cmd.ExecuteScalar() == DBNull.Value)
                acode = 1;
            else
                acode = int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1;
            cls.cmd.CommandText = "select VehicleID from Vehicle";
            SqlDataReader r = cls.cmd.ExecuteReader();
            ddlVehicleId.Items.Add("Select");
            while (r.Read())
            {
                ddlVehicleId.Items.Add(r[0].ToString());
            }
            r.Close();
            cls.cmd.CommandText = "select RefNo from Expense";
            r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Add("Select");
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
            }
            r.Close();

            txtRefNo.Text = acode.ToString();
            cls.con.Close();
            txtEntryDate.Text = String.Format("{0:dd/MM/yyyy}", DateTime.Today);
            if (Request.QueryString["type"].ToString().Equals("1"))
            {
                Label26.Text = "MAINTENANCE EXPENSE DETAILS";
            }
            else
                Label26.Text = "FUEL EXPENSE DETAILS";
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();

        try
        {

            DateTime dat = DateTime.ParseExact(txtEntryDate.Text, "dd/MM/yyyy", null);
            if (Request.QueryString["type"].ToString().Equals("1"))

                cls.cmd.CommandText = "insert into Expense values(" + txtRefNo.Text + ",'" + ddlVehicleId.SelectedItem.Text + "','" + String.Format("{0:MM-dd-yyyy}", dat) + "'," + TextBox3.Text + ",'" + DropDownList3.SelectedItem.Text + "','" + TextBox4.Text + "','Maintenance')";
            else
                cls.cmd.CommandText = "insert into Expense values(" + txtRefNo.Text + ",'" + ddlVehicleId.SelectedItem.Text + "','" + String.Format("{0:MM-dd-yyyy}", dat) + "'," + TextBox3.Text + ",'" + DropDownList3.SelectedItem.Text + "','" + TextBox4.Text + "','Fuel')";

            cls.cmd.ExecuteNonQuery();

            lblErrorMessage.Text = "Expense Details Saved.";

        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }
        SqlDataSource1.SelectCommand = "SELECT [RefNo], [VehicleId], Convert(Varchar(10),[EntryDate],103) As EntryDate, [Amount], [PaymentMode], [Remarks], [ExpenseType] FROM [Expense]";
        SqlDataSource1.DataBind();

    }
    protected void ddlVehicleId_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlVehicleId.SelectedItem.Text != "Select")
        {
            if (cls.con.State != ConnectionState.Open) cls.con.Open();

            cls.cmd.CommandText = "select Description,Model from vehicle where VehicleID='" + ddlVehicleId.SelectedItem.Text + "'";

            SqlDataReader r;
            r = cls.cmd.ExecuteReader();
            if (r.Read())
            {
                LblDescription.Text = r[0].ToString();
                LblModel.Text = r[1].ToString();
            }
            r.Close();

        }
    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Expense where RefNo='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Expense Record Deleted.";
        else
            lblErrorMessage.Text = "Expense Record Not Deleted.";
        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);

    }
    protected void Button2_Click(object sender, EventArgs e)
    {


        if (cls.con.State != ConnectionState.Open) cls.con.Open();

        cls.cmd.CommandText = "Select max(Refno) From Expense";

        int acode;
        if (cls.cmd.ExecuteScalar() == DBNull.Value)
            acode = 1;
        else
            acode = int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1;
        txtRefNo.Text = acode.ToString();        

    }
}
