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

public partial class ApproveOrdersToShopKeeper : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            fill();
            if (Request.QueryString["type"].ToString() == "3")
            {
                GridView1.Columns[0].Visible = false;
           
                GridView1.Columns[1].Visible = false;
            }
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
                cls.cmd.CommandText = "Select A.OrderNo,ApproveOrder,B.SNo,B.ItemName,B.Quantity,B.Rate,B.Total,Convert(Varchar(10),OrderDate,103) as OrderDate,FarmerId,UserName,CreditCardType,CreditCardNo,ValidFrom,ValidTo,BankName,BranchName,Amount,Address From OrderToFarmerMaster A,OrderToFarmerTrans B Where A.OrderNo=B.OrderNo and FarmerId='" + Session["farmerid"].ToString() + "' Order By A.OrderNo Desc";
            }
            else
            {
                cls.cmd.CommandText = "Select A.OrderNo,ApproveOrder,B.SNo,B.ItemName,B.Quantity,B.Rate,B.Total,Convert(Varchar(10),OrderDate,103) as OrderDate,FarmerId,UserName,CreditCardType,CreditCardNo,ValidFrom,ValidTo,BankName,BranchName,Amount,Address From OrderToFarmerMaster A,OrderToFarmerTrans B Where A.OrderNo=B.OrderNo and ApproveOrder=1 and FarmerId='" + Session["farmerid"].ToString() + "' Order By A.OrderNo Desc";
            }
            SqlDataSource1.SelectCommand = cls.cmd.CommandText;
          //  GridView1.DataSource = SqlDataSource1;
            GridView1.DataBind();
            SqlDataSource1.DataBind();
            if (Request.QueryString["type"].ToString() == "2")
            {
                GridView1.Columns[0].Visible = false;
                GridView1.Columns[1].Visible = false;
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
        if (e.CommandName == "approve")
        {
            cls.cmd.CommandText = "Update OrderToFarmerMaster Set ApproveOrder=1 Where OrderNo='" + GridView1.Rows[int.Parse(e.CommandArgument.ToString())].Cells[2].Text + "'";
            cls.cmd.ExecuteNonQuery();
        }
        else if (e.CommandName == "reject")
        {
            cls.cmd.CommandText = "Update OrderToFarmerMaster Set ApproveOrder=0 Where OrderNo='" + GridView1.Rows[int.Parse(e.CommandArgument.ToString())].Cells[2].Text + "'";
            cls.cmd.ExecuteNonQuery();
           
        }
 fill();
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
        cls.cmd.CommandText = "Update OrderToFarmerMaster Set ApproveOrder=1 Where OrderNo='" + GridView1.SelectedRow.Cells[2].Text + "'";
        cls.cmd.ExecuteNonQuery();
        fill();
    }
    protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        cls.cmd.CommandText = "Update OrderToFarmerMaster Set ApproveOrder=0 Where OrderNo='" + GridView1.Rows[e.RowIndex].Cells[2].Text + "'";
        cls.cmd.ExecuteNonQuery();
        fill();
    }
}
