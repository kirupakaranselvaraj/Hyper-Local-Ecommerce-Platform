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
using System.Data.SqlClient;


public partial class ViewShopKeepers : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["usertype"].ToString() == "admin")
        {
            Adminleftmenu1.Visible = true;
        }
        else if (Session["usertype"].ToString() == "farmer")
        {
            Farmerleftmenu1.Visible = true;
        }

        else if (Session["usertype"].ToString() == "shopkeeper")
        {
            Shopkeeperleftmenu1.Visible = true;
        }

        else if (Session["usertype"].ToString() == "customer")
        {
            Customerleftmenu1.Visible = true;
        }
        if (Page.IsPostBack == false)
        {
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();

            cls.cmd.CommandText = "Select Distinct(City) from ShopKeepers";
            SqlDataReader r = cls.cmd.ExecuteReader();
            DropDownList1.Items.Add("All");
            while (r.Read())
            {
                DropDownList1.Items.Add(r[0].ToString());
            }
            r.Close();

            if (Request.QueryString["approvetype"] == null)
            {
                return;
            }
            if (Request.QueryString["approvetype"].ToString() == "1")
            {
                Panel1.Visible = false;
            }
            else
            {
                Panel1.Visible = true;
                cls.cmd.CommandText = "Select ShopKeeperId,UserName from ShopKeepers";
                SqlDataReader r1 = cls.cmd.ExecuteReader();
                DropDownList2.Items.Clear();
                ListItem li = null;
                while (r1.Read())
                {
                    li = new ListItem();
                    li.Text = r1[0].ToString() + ":" + r1[1].ToString();
                    li.Value = r1[0].ToString();
                    DropDownList2.Items.Add(li);
                }
                r1.Close();
            }


        }


    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (DropDownList1.SelectedIndex == 0)
        {
            SqlDataSource1.SelectCommand = "SELECT ShopKeeperId,UserName,ShopKeeperName,Street,Address,City,PhoneNo,MailId,[BankName],[BankBranch],BankAcccountNo,Convert(Varchar(10),[EntryDate],103) as EntryDate,Activated FROM ShopKeepers";
        }
        else
        {
            SqlDataSource1.SelectCommand = "SELECT ShopKeeperId,UserName,ShopKeeperName,Street,Address,City,PhoneNo,MailId,[BankName],[BankBranch],BankAcccountNo,Convert(Varchar(10),[EntryDate],103) as EntryDate, Activated FROM ShopKeepers Where City='" + DropDownList1.SelectedItem.Text + "' Order By ShopKeeperId";
        }
        SqlDataSource1.DataBind();
        // GridView1.DataSource = SqlDataSource1;
        GridView1.DataBind();
    }

    protected void Button2_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open)
            cls.con.Open();

        cls.cmd.CommandText = "Update ShopKeepers Set Activated=1 Where ShopKeeperId='" + DropDownList2.SelectedItem.Value + "'";
        if (cls.cmd.ExecuteNonQuery() == 1)
        {
            cls.insertblockchainrecord(DropDownList2.SelectedItem.Value + "," + "ShopKeeper", "ShopKeeperApproval");

            lblErrorMessage.Text = "ShopKeeper Approved.";
            Button1_Click(Button1, e);
        } if (cls.con.State != ConnectionState.Open)
            cls.con.Open();

        cls.cmd.CommandText = "Update ShopKeepers Set Activated=1 Where ShopKeeperId='" + DropDownList2.SelectedItem.Value + "'";
        if (cls.cmd.ExecuteNonQuery() == 1)
        {
            cls.insertblockchainrecord(DropDownList2.SelectedItem.Value + "," + "ShopKeeper", "ShopKeeperApproval");
            lblErrorMessage.Text = "ShopKeeper Approved.";
            Button1_Click(Button1, e);
        }

    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open)
            cls.con.Open();

        cls.cmd.CommandText = "Update ShopKeepers Set Activated=0 Where ShopKeeperId='" + DropDownList2.SelectedItem.Value + "'";
        if (cls.cmd.ExecuteNonQuery() == 1)
        {
            cls.insertblockchainrecord(DropDownList2.SelectedItem.Value + "," + "ShopKeeper", "ShopKeeperRejected");
            lblErrorMessage.Text = "ShopKeeper Rejected.";

            Button1_Click(Button1, e);
        }

    }
    protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        if (e.Row.RowType == DataControlRowType.DataRow)
        {
            //GridView1.Rows[e.Row.in
            //e.Row.Cells[13].Text = "<img src='farmerimages/" + e.Row.Cells[13].Text + "' width='100' height='100'/>";
            e.Row.Cells[13].Text = "<a href='farmerimages/" + e.Row.Cells[13].Text + "'><img src='farmerimages/" + e.Row.Cells[13].Text + "' width='100' height='100'/></a>";


        }
    }
}

