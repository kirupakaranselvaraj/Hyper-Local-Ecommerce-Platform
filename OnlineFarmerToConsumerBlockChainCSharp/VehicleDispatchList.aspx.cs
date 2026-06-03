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

public partial class VehicleDispatchList : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            try
            {
                //string tpid = Session["tpid"].ToString();

                if (cls.con.State != ConnectionState.Open) cls.con.Open();

                cls.cmd.CommandText = "Select [RefNo],  Convert(Varchar(10),[EntryDate],103) As EntryDate, VehicleID,[DispatchFrom], [CustomerName], [Address],Phone, Remarks From VehicleDispatch";
                Label26.Text = "Vehicle Dispatch List";
                SqlDataSource1.SelectCommand = cls.cmd.CommandText;
                SqlDataSource1.DataBind();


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
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        try
        {
            //string tpid = Session["tpid"].ToString();

            if (cls.con.State != ConnectionState.Open) cls.con.Open();

            if (CheckBox1.Checked)
            {
                cls.cmd.CommandText = "Select [RefNo],  Convert(Varchar(10),[EntryDate],103) As EntryDate, VehicleID,[DispatchFrom], [CustomerName], [Address],Phone, Remarks From VehicleDispatch";
                Label26.Text = "Vehicle Dispatch List";
            }
            else
            {
                DateTime d1 = DateTime.ParseExact(TextBox1.Text, "dd/MM/yyyy", null);
                DateTime d2 = DateTime.ParseExact(TextBox2.Text, "dd/MM/yyyy", null);
                cls.cmd.CommandText = "Select [RefNo],  Convert(Varchar(10),[EntryDate],103) As EntryDate, VehicleID,[DispatchFrom], [CustomerName], [Address],Phone, Remarks From VehicleDispatch Where EntryDate>='" + String.Format("{0:MM-dd-yyyy}", d1) + "' and  EntryDate<='" + String.Format("{0:MM-dd-yyyy}", d2) + "'";
                Label26.Text = "Vehicle Dispatch List From " + TextBox1.Text + " To " + TextBox2.Text + "";

            }
            SqlDataSource1.SelectCommand = cls.cmd.CommandText;
            SqlDataSource1.DataBind();
        }
        catch (Exception ex)
        {
            
        }
        finally
        {
            cls.con.Close();

        }
    }
}
