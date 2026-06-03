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

public partial class harvest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            TextBox1.Text = Session["farmerid"].ToString();
            S1.Text = Session["un"].ToString();
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();
            cls.cmd.CommandText = "select itemname from cultivate where farmerId='" + Session["farmerid"].ToString() + "'";
            SqlDataReader r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Add("All");
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
            }
            r.Close();
        }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {

        try
        {
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();

            cls.cmd.CommandText = "Select coalesce( max(sno),0 )+1 from Harvest";


            int sno = int.Parse(cls.cmd.ExecuteScalar().ToString());

            int discpercent = 0;
            int discallowed=0;
            if (txtDiscountPercent.Enabled)
            {
                discallowed=1;
                try
                {
                    discpercent = int.Parse(txtDiscountPercent.Text);
                }
                catch (Exception ex)
                {

                }
            }


            int dp=0;
            double da=0;
            double gt=0;
            double nt=0;
            double up=0;
            if (txtDiscountPercent.Text != "")
            {
                dp = int.Parse(txtDiscountPercent.Text);
            }
            if (txtUnitPrice.Text != "")
            {
                up = double.Parse(txtUnitPrice.Text);
            }
            if (txtDiscountAmount.Text != "")
            {
                da = double.Parse(txtDiscountAmount.Text);
            }
            if (txtGrossTotal.Text != "")
            {
                gt = double.Parse(txtGrossTotal.Text);
            }
            if (txtNetAmount.Text != "")
            {
                nt= double.Parse(txtNetAmount.Text);
            }
            
            cls.cmd.CommandText = "Insert into Harvest Values(" + sno.ToString() + ",'" + string.Format("{0:MM-dd-yyyy}", DateTime.Today) + "','" + Session["farmerid"].ToString() + "','" + DropDownList2.SelectedItem.Text + "','" + txtHarvestQty.Text + "','" + DropDownList1.SelectedItem.Text + "','" + txtDetails.Text + "'," + discallowed  +"," + dp + "," + up + "," +  gt +"," + da + "," + nt + ")";




            //Console.WriteLine ("Sum of {0:MM-dd-yyyy} and {1} is {2} ",  doj,b,res);

            //Insert into Cultivate Values(101,'12-12-2020','f001','
            if (cls.cmd.ExecuteNonQuery() > 0)
            {
                cls.insertblockchainrecord(sno.ToString() + "," + DropDownList2.SelectedItem.Text + "," + txtHarvestQty.Text, "HarvestEntry");

                lblTempId.Text = "Harvest Entry Saved.";
            }
            else
            {
                lblTempId.Text = "Harvest Entry Not Saved.";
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

        int dp=0;
        double da=0;
        double gt=0;
        double nt=0;
        double up=0;
        if (txtDiscountPercent.Text != "")
        {
            dp = int.Parse(txtDiscountPercent.Text);
        }
        if (txtUnitPrice.Text != "")
        {
            up = double.Parse(txtUnitPrice.Text);
        }
        int qty;
        qty=int.Parse(txtHarvestQty.Text);
        gt=qty*up ;

        da = (gt*(dp/100.0));

        txtGrossTotal.Text = string.Format("{0:0.00}", gt);
        txtDiscountAmount.Text = string.Format("{0:0.00}", da);
        nt = gt - da;
        txtNetAmount.Text = string.Format("{0:0.00}", nt);



    }
    protected void txtDetails_TextChanged(object sender, EventArgs e)
    {

    }
    protected void txtDetails_TextChanged1(object sender, EventArgs e)
    {
       // if (txtDetails_TextChanged1.length

    }
    protected void RadioButton2_CheckedChanged(object sender, EventArgs e)
    {
        if (RadioButton2.Checked)
        {
            txtDiscountPercent.Text = "0";
            txtDiscountPercent.Enabled = false;
        }
    }
    protected void RadioButton1_CheckedChanged(object sender, EventArgs e)
    {
        if (RadioButton1.Checked)
        {
            
            txtDiscountPercent.Enabled = true;
        }
    }
}
