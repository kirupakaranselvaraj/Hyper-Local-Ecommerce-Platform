using System;
using System.Data;
using System.Data.SqlClient ;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

public partial class Salarylist : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            try
            {
                //string tpid = Session["tpid"].ToString();

                if (cls.con.State != ConnectionState.Open) cls.con.Open();
                if (Request.QueryString["type"].ToString().Equals("1"))
                {
                    cls.cmd.CommandText = "Select [SNo], [Code], Convert(Varchar(10),[EntryDate],103) As EntryDate, [ForMonth], [ForYear], [Amount], [PaymentMode], Remarks, [Type] From Salary Where Type='Staff'";
                    Label26.Text = "Staffs Salary";
                }
                else
                {
                    cls.cmd.CommandText = "Select [SNo], [Code], Convert(Varchar(10),[EntryDate],103) As EntryDate, [ForMonth], [ForYear], [Amount], [PaymentMode], Remarks, [Type] From Salary Where Type='Labor'";
                    Label26.Text = "Labors Wage";
                }
                SqlDataSource1.SelectCommand = cls.cmd.CommandText;
                SqlDataSource1.DataBind();


            }
            catch (Exception ex)
            {
                lblErrorMessage.Text = ex.Message;
            }
            finally
            {
                cls.con.Close();
            }
        }
    }
}
