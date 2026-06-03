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

public partial class BrickStock : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {

            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select BrickTypeCode From BrickType";
            SqlDataReader r = cls.cmd.ExecuteReader();
            D1.Items.Add("Select");
            
            while (r.Read())
            {
                D1.Items.Add(r[0].ToString());
            }
            r.Close();
            cls.con.Close();
            fill();
        }
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        int qty = int.Parse(T4.Text);

        string bcode = D2.SelectedItem.Text.Split(new char[] { ':' })[0];

        cls.cmd.CommandText = "insert into Brickstock([BrickTypeCode], [BrickCode], StockType,UOM, [Quantity], [Rate], [GrossAmount], [TaxPercent], [TaxAmount], [NetAmount],EntryDate) values('" + D1.SelectedItem.Text + "','" + bcode + "','" + DropDownList2.SelectedItem.Text + "','Nos'," + qty + "," + T5.Text + "," + T6.Text + "," + T7.Text + "," + T8.Text + "," + T9.Text + ",'" + String.Format("{0:MM-dd-yyyy}", DateTime.Today) + "')";
        if (cls.cmd.ExecuteNonQuery() > 0)
        {
            Label5.Text = "Brick Stock Updated";
            fill();
        }
        else
            Label5.Text = "Brick Stock Not Updated";
        cls.con.Close();
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        int amt = int.Parse(T4.Text) * int.Parse(T5.Text);
        T6.Text = amt.ToString();
    }
    protected void Button3_Click(object sender, EventArgs e)
    {
        int amt = int.Parse(T6.Text);
        int tax = int.Parse(T7.Text);
        decimal taxamount = amt * tax / 100;
        T8.Text = string.Format("{0:0.00}", taxamount);
        decimal netamt = amt + taxamount;
        T9.Text = string.Format("{0:0.00}", netamt);

    }
    protected void D1_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select BrickCode,BrickName From Brick Where BrickTypeCode='" + D1.SelectedItem.Text + "'";
        SqlDataReader r = cls.cmd.ExecuteReader();
        D2.Items.Clear();
        D2.Items.Add("Select");

        while (r.Read())
        {
            D2.Items.Add(r[0].ToString() + ":" + r[1].ToString());
        }
        r.Close();
        cls.con.Close();
        T7.Text = "4";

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
    protected void D2_SelectedIndexChanged(object sender, EventArgs e)
    {

        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Select BrickRate From Brick Where BrickCode='" + D2.SelectedItem.Text.Split(new char[] { ':' })[0] + "'";
        SqlDataReader r = cls.cmd.ExecuteReader();
        if (r.Read())
        {
            T5.Text = r[0].ToString();
        }
        r.Close();


    }
    protected void T4_TextChanged(object sender, EventArgs e)
    {
        if (T4.Text != "" && T5.Text != "")
        {
            decimal amt = decimal.Parse(T4.Text) * decimal.Parse(T5.Text);
            T6.Text = amt.ToString("N2");

            amt = decimal.Parse(T6.Text);
            decimal tax = decimal.Parse(T7.Text);
            decimal taxamount = amt * tax / 100;
            T8.Text = string.Format("{0:0.00}", taxamount);
            decimal netamt = amt + taxamount;
            T9.Text = string.Format("{0:0.00}", netamt);
        }
    }
}
