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

public partial class viewblockchains : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

        if (Page.IsPostBack == false)
        {
            if (cls.con.State != ConnectionState.Open)
                cls.con.Open();
            SqlDataSource1.SelectCommand = "SELECT * FROM BlockChain";
            SqlDataSource1.DataBind();
            // GridView1.DataSource = SqlDataSource1;
            GridView1.DataBind();
        }
    }
}
