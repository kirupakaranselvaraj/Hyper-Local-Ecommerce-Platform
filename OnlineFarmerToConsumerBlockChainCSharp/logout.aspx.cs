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

public partial class logout : System.Web.UI.Page
{
   
    protected void Page_Load(object sender, EventArgs e)
    {

        try
        {
            if (Session["ut"].ToString().Equals("admin"))
            {
                Session["username"] = "";
                Session["un"] = "";
                Session["ut"] = "";
                Session.Abandon();
            }
            else if (Session["ut"].ToString().Equals("shopkeeper"))
            {
                Session["shopkeeperid"] = "";
                Session["username"] = "";
                Session["un"] = "";
                Session["ut"] = "";
                Session.Abandon();
            }
            else if (Session["ut"].ToString().Equals("customer"))
            {
                Session["shopkeeperid"] = "";
                Session["username"] = "";
                Session["un"] = "";
                Session["ut"] = "";
                Session.Abandon();
            }
        }
        catch (Exception ex)
        {
            Response.Redirect("adminlogin.aspx");
            return;
        }
        Response.Redirect("adminlogin.aspx");
    }
}
