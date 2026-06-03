using System;
using System.Net;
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

public partial class BrickDelivery : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {

            if (cls.con.State != ConnectionState.Open) cls.con.Open();

            cls.cmd.CommandText = "Select max(Refno) From BrickDelivery";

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
            cls.cmd.CommandText = "select LaborCode from Labor";
            SqlDataReader r2 = cls.cmd.ExecuteReader();
            ddldriveId.Items.Add("Select");
            while (r2.Read())
            {
                ddldriveId.Items.Add(r2[0].ToString());
            }
            r2.Close();
            cls.cmd.CommandText = "select Customerid from Customers";
            SqlDataReader r3 = cls.cmd.ExecuteReader();
            ddlcustomerId.Items.Add("Select");
            while (r3.Read())
            {
                ddlcustomerId.Items.Add(r3[0].ToString());
            }
            r3.Close();

            cls.cmd.CommandText = "select BrickCode from Brick";
            r3 = cls.cmd.ExecuteReader();
            DropDownList1.Items.Add("Select");
            while (r3.Read())
            {
                DropDownList1.Items.Add(r3[0].ToString());
            }
            r3.Close();

            txtRefNo.Text = acode.ToString();
            cls.con.Close();
            txtEntryDate.Text = String.Format("{0:dd/MM/yyyy}", DateTime.Today);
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
    protected void Button1_Click1(object sender, EventArgs e)
    {
        
        
        if (cls.con.State != ConnectionState.Open) cls.con.Open();

        try
        {

            DateTime dat = DateTime.ParseExact(txtEntryDate.Text, "dd/MM/yyyy", null);

            DateTime ddEntryDate = DateTime.ParseExact(txtEntryDate.Text, "dd/MM/yyyy", null);

            cls.cmd.CommandText = "insert into BrickDelivery values(" + txtRefNo.Text + ",'" + String.Format("{0:MM-dd-yyyy hh:mm tt}", ddEntryDate) + "','" + ddlVehicleId.SelectedItem.Text + "','" + ddldriveId.SelectedItem.Text + "','" + ddlDespatch.SelectedItem.Text + "','" + ddlcustomerId.SelectedItem.Text + "','" + DropDownList1.SelectedItem.Text + "'," + TextBox1.Text + ",'" + txtRemarks.Text + "')";
            cls.cmd.ExecuteNonQuery();
            cls.cmd.CommandText="Select Mobile From Customers Where CustomerId='" + ddlcustomerId.SelectedItem.Text  + "'";
            string mob=cls.cmd.ExecuteScalar().ToString();

            lblErrorMessage.Text = "Brick Delivery Details Saved.";
            fill();
            try
            {
                SendSMS(mob, "Brick Delivery Made with Quantity:" + TextBox1.Text);
            }
            catch (Exception ex1) { }
        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }

        //SqlDataSource1.SelectCommand = "Select [RefNo],Convert (Varchar(10),[EntryDate],103) as EntryDate [VehicleID], [DispatchFrom], [CustomerName], [Address], [Phone], [Remarks] From BrickDelivery";
        //SqlDataSource1.DataBind();
    }

    void SendSMS(string mobno, string mymessage)
    {

        try
        {
            HttpWebRequest webreq = (HttpWebRequest)(WebRequest.Create("http://india.timessms.com/http-api/receiverall.asp?username=" + "shobanasj" + "&password=" + "9431007" + "&sender=Demo&cdmasender=9789172828&to=" + mobno + "&message=" + mymessage));

            //Dim webreq As HttpWebRequest = WebRequest.Create("http://india.timessms.com/http-api/receiverall.asp?username=" & "karthi90" & "&password=" & "9431007" & "&sender=Demo&cdmasender=9047885085&to=" & mobno & "&message=" & mymessage)

            //' Dim webreq As HttpWebRequest = WebRequest.Create("http://india.timessms.com/http-api/receiverall.asp?username=" & "shobanasj" & "&password=" & "9431007" & "&sender=Demo&cdmasender=9789172828&to=" & mobno & "&message=" & mymessage)
            HttpWebResponse webres = (HttpWebResponse)(webreq.GetResponse());
            System.IO.Stream ms = webres.GetResponseStream();
        }

        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
    }
    protected void Button2_Click(object sender, EventArgs e)
    {

    }

    protected void ddlcoustomerId_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();


        cls.cmd.CommandText = "select CustomerName,Address,Phone from Customers where Customerid='" + ddlcustomerId.SelectedItem.Text + "'";
        SqlDataReader r = cls.cmd.ExecuteReader();
        if (r.Read())
        {
            txtCustomerName.Text = r[0].ToString();
            txtAddress.Text = r[1].ToString();
            txtPhone.Text = r[2].ToString();

        }
        r.Close();
        cls.con.Close();
    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From BrickDelivery where RefNo='" + DropDownList2.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "BrickDelivery Record Deleted.";
        else
            lblErrorMessage.Text = "BrickDelivery Record Not Deleted.";

        fill();

        DropDownList2.Items.RemoveAt(DropDownList2.SelectedIndex);
    }
}
