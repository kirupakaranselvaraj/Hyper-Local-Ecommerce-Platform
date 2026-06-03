using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class cultivate : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            TextBox1.Text = Session["farmerid"].ToString();
            S1.Text = Session["un"].ToString();
        }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
      
    try
    {
        if (cls.con.State != ConnectionState.Open)
            cls.con.Open();

        cls.cmd.CommandText = "Select coalesce( max(sno),0 )+1 from Cultivate";

        
        int sno = int.Parse(cls.cmd.ExecuteScalar().ToString()) ;

        cls.cmd.CommandText = "Insert into Cultivate Values(" + sno.ToString() + ",'" + string.Format("{0:MM-dd-yyyy}", DateTime.Today) + "','" + Session["farmerid"].ToString() + "','" + txtItemName.Text + "','" + txtHarvestQty.Text + "','" + DropDownList1.SelectedItem.Text + "','" +  txtDetails.Text + "')";



        
        //Console.WriteLine ("Sum of {0:MM-dd-yyyy} and {1} is {2} ",  doj,b,res);

        //Insert into Cultivate Values(101,'12-12-2020','f001','
        if (cls.cmd.ExecuteNonQuery() > 0)
        {
            cls.insertblockchainrecord(sno.ToString() + "," + txtItemName.Text + "," + txtHarvestQty.Text, "CultivateEntry");

            lblTempId.Text = "Cultivate Entry Saved.";
        }
        else
        {
            lblTempId.Text = "Cultivate Entry Not Saved.";
        }
    }
    catch (Exception ex)
    {
        lblTempId.Text = ex.Message;
    }
    finally
    {

    }

    }
    protected void Button3_Click(object sender, EventArgs e)
    {

    }
}
