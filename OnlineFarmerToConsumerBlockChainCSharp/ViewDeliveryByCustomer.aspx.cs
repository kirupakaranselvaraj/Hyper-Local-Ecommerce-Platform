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

public partial class ViewDeliveryByCustomer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            fill();
        }
    }
    public void fill()
    {
        try
        {
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();
            if (Request.QueryString["type"].ToString() == "1")
            {
                cls.cmd.CommandText = "Select A.OrderNo,B.SNo,B.ItemName,B.Quantity,B.Rate,B.Total,Convert(Varchar(10),OrderDate,103) as OrderDate,ShopKeeperId,UserName,CreditCardType,CreditCardNo,ValidFrom,ValidTo,BankName,BranchName,Amount,Address,ApproveOrder From OrderToShopKeeperMaster A,OrderToShopKeeperTrans B Where A.OrderNo=B.OrderNo and ApproveOrder=1 and CustomerId='" + Session["customerid"].ToString() + "' Order By A.OrderNo Desc";
            }
            else
            {
                cls.cmd.CommandText = "Select A.OrderNo,B.SNo,B.ItemName,B.Quantity,B.Rate,B.Total,Convert(Varchar(10),OrderDate,103) as OrderDate,ShopKeeperId,UserName,CreditCardType,CreditCardNo,ValidFrom,ValidTo,BankName,BranchName,Amount,Address,ApproveOrder From OrderToShopKeeperMaster A,OrderToShopKeeperTrans B Where A.OrderNo=B.OrderNo and DeliveryMade=1 and CustomerId='" + Session["customerid"].ToString() + "' Order By A.OrderNo Desc";
            }

            SqlDataSource1.SelectCommand = cls.cmd.CommandText;
           // GridView1.DataSource = SqlDataSource1;
            GridView1.DataBind();
            SqlDataSource1.DataBind();
            if (Request.QueryString["type"].ToString() == "2")
            {
                GridView1.Columns[0].Visible = false;
            }
        }
        catch (Exception ex)
        {

        }
    }
    protected void GridView1_PageIndexChanging(object sender, GridViewPageEventArgs e)
    {
        GridView1.PageIndex = e.NewPageIndex;
        fill();

    }
    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        /*if (e.CommandName == "delivery")
        {
            cls.cmd.CommandText = "Update OrderToShopKeeperMaster Set DeliveryMade=1,DeliveryDate='" + string.Format("{0:MM-dd-yyyy}", DateTime.Today) + "' Where OrderNo='" + GridView1.Rows[int.Parse(e.CommandArgument)].Cells[1].Text + "'";
            cls.cmd.ExecuteNonQuery();
        }
        */

    }
}
