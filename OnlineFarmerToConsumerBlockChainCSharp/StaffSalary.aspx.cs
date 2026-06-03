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

public partial class StaffSalary : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Page.IsPostBack == false)
        {

            DropDownList2.Items.Add("Jan");
            DropDownList2.Items.Add("Feb");
            DropDownList2.Items.Add("Mar");
            DropDownList2.Items.Add("Apr");
            DropDownList2.Items.Add("May");
            DropDownList2.Items.Add("Jun");
            DropDownList2.Items.Add("Jul");
            DropDownList2.Items.Add("Aug");
            DropDownList2.Items.Add("Sep");
            DropDownList2.Items.Add("Oct");
            DropDownList2.Items.Add("Nov");
            DropDownList2.Items.Add("Dec");

            DropDownList2.SelectedIndex = DateTime.Today.Month - 1;

            TextBox2.Text = DateTime.Now.Year.ToString();

            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            if (Request.QueryString["type"].ToString().Equals("1"))
                cls.cmd.CommandText = "Select StaffCode From Staff";
            else
                cls.cmd.CommandText = "Select LaborCode From Labor";
            SqlDataReader r = cls.cmd.ExecuteReader();
            while (r.Read())
            {
                DropDownList1.Items.Add(r[0].ToString());
            }
            r.Close();
            cls.cmd.CommandText = "Select SNo From Salary";
            r = cls.cmd.ExecuteReader();
            while (r.Read())
            {
                DropDownList4.Items.Add(r[0].ToString());
            }
            r.Close();
            TextBox1.Text = String.Format("{0:dd/MM/yyyy}", DateTime.Today);
            if (Request.QueryString["type"].ToString().Equals("1"))

                Label26.Text = "STAFF SALARY DETAILS";
            else
                Label26.Text = "LABOR WAGE DETAILS";
        }

    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();

        try
        {

            DateTime dat = DateTime.ParseExact(TextBox1.Text, "dd/MM/yyyy", null);


            if (Request.QueryString["type"].ToString().Equals("1"))

                cls.cmd.CommandText = "insert into Salary values('" + DropDownList1.SelectedItem.Text + "','" + String.Format("{0:MM-dd-yyyy}", dat) + "','" + DropDownList2.SelectedItem.Text + "'," + TextBox2.Text + "," + TextBox3.Text + ",'" + DropDownList3.SelectedItem.Text + "','" + TextBox4.Text + "','Staff')";
            else
                cls.cmd.CommandText = "insert into Salary values('" + DropDownList1.SelectedItem.Text + "','" + String.Format("{0:MM-dd-yyyy}", dat) + "','" + DropDownList2.SelectedItem.Text + "'," + TextBox2.Text + "," + TextBox3.Text + ",'" + DropDownList3.SelectedItem.Text + "','" + TextBox4.Text + "','Labor')";

            cls.cmd.ExecuteNonQuery();

            lblErrorMessage.Text = "Salary Details Saved.";

        }
        catch (Exception ex)
        {
            lblErrorMessage.Text = ex.Message;
        }
        finally
        {
            cls.con.Close();
        }
        SqlDataSource1.SelectCommand = "SELECT [SNo], [Code], Convert(Varchar(10),[EntryDate],103) As EntryDate, [ForMonth], [ForYear], [Amount], [PaymentMode], Remarks, [Type] FROM [Salary]";
        SqlDataSource1.DataBind();

    }
    protected void Button4_Click(object sender, EventArgs e)
    {
        if (cls.con.State != ConnectionState.Open) cls.con.Open();
        cls.cmd.CommandText = "Delete From Salary where SNo='" + DropDownList4.SelectedItem.Text + "'";
        if (cls.cmd.ExecuteNonQuery() > 0)
            lblErrorMessage.Text = "Salary Record Deleted.";
        else
            lblErrorMessage.Text = "Salary Record Not Deleted.";
        DropDownList4.Items.RemoveAt(DropDownList4.SelectedIndex);

    }
    protected void Button2_Click(object sender, EventArgs e)
    {

    }
}
