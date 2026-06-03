using System;
using System.Data;
using System.Data.SqlClient ;
using System.Configuration;
using System.Collections;
using System.Collections.Generic ;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class ViewBrickStock : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open)
        {
            cls.con.Open();
        }

        DataTable dt = new DataTable();
        DataColumn dc1 = new DataColumn("SNo");
        DataColumn dc2 = new DataColumn("BrickCode");
        DataColumn dc3 = new DataColumn("BrickName");
        DataColumn dc4 = new DataColumn("Purchase");
        DataColumn dc5 = new DataColumn("Delivery");
        DataColumn dc6 = new DataColumn("StockBalance");

        dt.Columns.Add(dc1);
        dt.Columns.Add(dc2);
        dt.Columns.Add(dc3);
        dt.Columns.Add(dc4);
        dt.Columns.Add(dc5);
        dt.Columns.Add(dc6);
        cls.cmd.CommandText = "Select BrickCode From Brick";
        SqlDataReader r = cls.cmd.ExecuteReader();
        List<string> bcodes = new List<string>();
        while (r.Read())
        {
            bcodes.Add(r[0].ToString());
        }
        r.Close();
        int pqty, dqty, stock;
        DataRow dr = null;
        int cnt = 0;

        foreach (string s in bcodes)
        {
            pqty = 0;
            dqty = 0;
            stock = 0;
            cnt++;
            dr = dt.NewRow();
            cls.cmd.CommandText = "Select Sum(Quantity) From BrickStock Where BrickCode='" + s + "'";
            if (cls.cmd.ExecuteScalar() == null)
            {

            }
            else if (cls.cmd.ExecuteScalar() == DBNull.Value)
            {

            }
            else
            pqty = int.Parse(cls.cmd.ExecuteScalar().ToString());

            cls.cmd.CommandText = "Select Sum(BrickQty) From BrickDelivery Where BrickCode='" + s + "'";
            if (cls.cmd.ExecuteScalar() == null)
            {

            }
            else if (cls.cmd.ExecuteScalar() == DBNull.Value )
            {

            }
            else
            dqty = int.Parse(cls.cmd.ExecuteScalar().ToString());

            dr["SNo"] = cnt.ToString();

            dr["BrickCode"] = s;
            cls.cmd.CommandText = "Select BrickName From Brick Where BrickCode='" + s + "'";
            dr["BrickName"] = cls.cmd.ExecuteScalar().ToString();

            dr["Purchase"] = pqty.ToString();
            dr["Delivery"] = dqty.ToString();
            stock = pqty - dqty;
            dr["StockBalance"] = stock.ToString();
            dt.Rows.Add(dr);
        }
                GridView1.DataSource = dt;
        GridView1.DataBind();


    }
}
