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

public partial class viewharvest : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        /*if (Session["ut"].ToString().Equals("admin"))
        {
            Adminleftmenu1.Visible = true;
            Farmerleftmenu1.Visible = false;
        }
        else
        {
            Adminleftmenu1.Visible = false;
            Farmerleftmenu1.Visible = true;
        }*/

        if (Session["ut"].ToString().Equals("admin"))
        {
            Adminleftmenu1.Visible = true;
            // Farmerleftmenu1.Visible = false;
        }
        else if (Session["ut"].ToString().Equals("farmer"))
        {
            //   Adminleftmenu1.Visible = false;
            Farmerleftmenu1.Visible = true;
        }
        else if (Session["ut"].ToString().Equals("shopkeeper"))
        {
            shopkeeperleftmenu1.Visible = true;
            // Farmerleftmenu1.Visible = true;
        }
        else if (Session["ut"].ToString().Equals("customer"))
        {
            customerleftmenu1.Visible = true;
            // Farmerleftmenu1.Visible = true;
        }

        if (Page.IsPostBack == false)
        {
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();


            if (!(Session["ut"].ToString().Equals("farmer")))
            {
                cls.cmd.CommandText = "Select Distinct(ItemName) from harvest";
            }
            else if (Session["ut"].ToString().Equals("farmer"))
            {
                cls.cmd.CommandText = "Select Distinct(ItemName) from harvest Where FarmerId='" + Session["farmerid"].ToString() + "'";
            }
            SqlDataReader r = cls.cmd.ExecuteReader();
            DropDownList1.Items.Add("All");
            while (r.Read())
            {
                DropDownList1.Items.Add(r[0].ToString());
            }
            r.Close();


        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {

        if (Session["ut"].ToString().Equals("admin"))
        {
            if (DropDownList1.SelectedIndex == 0)
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId Order By SNo Desc";
            }
            else
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and ItemName='" + DropDownList1.SelectedItem.Text + "' Order By SNo Desc";
            }
        }
        else
        {
            if (DropDownList1.SelectedIndex == 0)
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and A.FarmerId='" + Session["farmerid"].ToString() + "' Order By SNo Desc";
            }
            else
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and ItemName='" + DropDownList1.SelectedItem.Text + "' and A.FarmerId='" + Session["farmerid"].ToString() + "' Order By SNo Desc";
            }
        }



        SqlDataSource1.DataBind();
        // GridView1.DataSource = SqlDataSource1;
        GridView1.DataBind();
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        if (!(Session["ut"].ToString().Equals("farmer")))
        {
            if (CheckBox1.Checked)
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId";
            }
            else
            {
                DateTime fd = Calendar1.SelectedDate;
                DateTime td = Calendar2.SelectedDate;
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and A.EntryDate>='" + string.Format("{0:MM-dd-yyyy}", fd) + " 00:00:00'  and A.EntryDate<='" + string.Format("{0:MM-dd-yyyy}", td) + " 23:59:59'";
            }
        }
        else if (Session["ut"].ToString().Equals("farmer"))
        {
            if (CheckBox1.Checked)
            {
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and A.FarmerId='" + Session["farmerid"].ToString() + "' Order By SNo Desc";
            }
            else
            {
                DateTime fd = Calendar1.SelectedDate;
                DateTime td = Calendar2.SelectedDate;
                SqlDataSource1.SelectCommand = "SELECT [SNo],Convert(Varchar(10),A.EntryDate,103) as EntryDate,A.FarmerId,UserName,FarmerName,[ItemName],[HarvestQty],[UnitOfMeasure],[Details],DiscountAllowed,DiscountPercent,UnitPrice,GrossTotal,DiscountAmount,NetTotal FROM harvest A,Farmers B Where A.FarmerId=B.FarmerId and A.EntryDate>='" + string.Format("{0:MM-dd-yyyy}", fd) + " 00:00:00'  and A.EntryDate<='" + string.Format("{0:MM-dd-yyyy}", td) + " 23:59:59' and A.FarmerId='" + Session["farmerid"].ToString() + "' Order By SNo Desc";
            }
        }

        SqlDataSource1.DataBind();
        // GridView1.DataSource = SqlDataSource1;
        GridView1.DataBind();
    }
}
