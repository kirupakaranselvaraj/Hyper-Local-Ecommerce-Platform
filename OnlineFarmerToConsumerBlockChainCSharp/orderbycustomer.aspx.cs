using Microsoft.VisualBasic;
using System;
using System.Web.UI.WebControls;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.Data.SqlClient;
partial class orderbycustomer : System.Web.UI.Page
{
    public struct ItemRecord
    {
        //public string ItemCode;
        public string ItemName;
        public int Qty;
        public decimal Rate;
        public decimal Total;
    }


    SqlDataAdapter da = new SqlDataAdapter(cls.cmd);
    DataTable dt = new DataTable();
    public void fillgridview()
    {
        //List<ItemRecord> al = (List<ItemRecord>)Session["ShoppingItems"];
        // List<string> ic = (List<string>)Session["ItemCodes"];
        List<string> inames = (List<string>)Session["ItemNames"];
        List<string> iq = (List<string>)Session["ItemQty"];
        List<string> ir = (List<string>)Session["ItemRate"];
        List<string> it = (List<string>)Session["ItemTotal"];

        dt = new DataTable();
        DataRow dr = null;
        // DataColumn dc0 = new DataColumn("ItemCode");
        DataColumn dc1 = new DataColumn("ItemName");
        DataColumn dc2 = new DataColumn("Rate");
        DataColumn dc3 = new DataColumn("Qty");
        DataColumn dc4 = new DataColumn("Total");
        //  dt.Columns.Add(dc0);

        dt.Columns.Add(dc1);
        dt.Columns.Add(dc2);
        dt.Columns.Add(dc3);
        dt.Columns.Add(dc4);


        for (int i = 0; i < inames.Count; i++)
        //foreach (ItemRecord ir in al)
        {
            dr = dt.NewRow();
            //   dr[0] = ic[i];// ir.ItemCode;
            dr[0] = inames[i];//ir.ItemName;i];
            dr[1] = iq[i];// ir.Qty;
            dr[2] = ir[i];// ir.Rate;
            dr[3] = it[i];// ir.Total;
            dt.Rows.Add(dr);
        }
        Session["dt"] = dt;
        GridView1.DataSource = Session["dt"];
        GridView1.DataBind();

    }

    protected void Button1_Click(object sender, System.EventArgs e)
    {
        ItemRecord i = default(ItemRecord);
        //  i.ItemCode = D2.SelectedItem.Value;
        i.ItemName = D2.SelectedItem.Value.ToString();
        i.Rate = decimal.Parse(DropDownList2.SelectedItem.Text);
        i.Qty = int.Parse(T4.Text);
        i.Total = decimal.Parse(T9.Text);


        // ((List<string>)Session["ItemCodes"]).Add(i.ItemCode);
        ((List<string>)Session["ItemNames"]).Add(i.ItemName);
        ((List<string>)Session["ItemQty"]).Add(i.Qty.ToString());
        ((List<string>)Session["ItemRate"]).Add(i.Rate.ToString());
        ((List<string>)Session["ItemTotal"]).Add(i.Total.ToString());
        // ((List<ItemRecord>)Session["ShoppingItems"]).Add(i);


        // List<ItemRecord> al = (List<ItemRecord>)Session["ShoppingItems"];
        fillgridview();
        Table2.Rows.Clear();
        //Dim row As TableRow
        //Dim c1 As TableCell
        //Dim c2 As TableCell
        //Dim c3 As TableCell
        //Dim c4 As TableCell
        //Dim c5 As TableCell
        decimal totalamt = default(decimal);
        for (int i1 = 0; i1 < ((List<string>)Session["ItemTotal"]).Count; i1++)
        //foreach (ItemRecord ir in al)
        {
            //row = New TableRow
            //c1 = New TableCell
            //c2 = New TableCell
            //c3 = New TableCell
            //c4 = New TableCell
            //c5 = New TableCell
            //row.Cells.Add(c1)
            //row.Cells.Add(c2)
            //row.Cells.Add(c3)
            //row.Cells.Add(c4)
            //row.Cells.Add(c5)
            //c1.Text = ir.ItemName
            //c2.Text = ir.Rate
            //c2.HorizontalAlign = HorizontalAlign.Right
            //c3.Text = ir.Qty
            //c3.HorizontalAlign = HorizontalAlign.Right
            //c4.Text = ir.Total
            //c4.HorizontalAlign = HorizontalAlign.Right
            //totalamt += ir.Total;
            totalamt += decimal.Parse(((List<string>)Session["ItemTotal"])[i1]);
            //Table2.Rows.Add(row)
        }
        TextBox5.Text = String.Format("{0:0.00}", totalamt);

    }
    public void Calctotal()
    {
        //ArrayList al = (ArrayList)Session["ShoppingItems"];

        Table2.Rows.Clear();
        //Dim row As TableRow
        //Dim c1 As TableCell
        //Dim c2 As TableCell
        //Dim c3 As TableCell
        //Dim c4 As TableCell
        //Dim c5 As TableCell
        decimal totalamt = default(decimal);

        for (int i = 0; i < ((List<string>)Session["ItemTotal"]).Count; i++)

        //foreach (ItemRecord ir in al)
        {
            //row = New TableRow
            //c1 = New TableCell
            //c2 = New TableCell
            //c3 = New TableCell
            //c4 = New TableCell
            //c5 = New TableCell
            //row.Cells.Add(c1)
            //row.Cells.Add(c2)
            //row.Cells.Add(c3)
            //row.Cells.Add(c4)
            //row.Cells.Add(c5)
            //c1.Text = ir.ItemName
            //c2.Text = ir.Rate
            //c2.HorizontalAlign = HorizontalAlign.Right
            //c3.Text = ir.Qty
            //c3.HorizontalAlign = HorizontalAlign.Right
            //c4.Text = ir.Total
            //c4.HorizontalAlign = HorizontalAlign.Right
            //totalamt += ir.Total;
            totalamt += decimal.Parse(((List<string>)Session["ItemTotal"])[i]);
            //Table2.Rows.Add(row)
        }
        TextBox5.Text = String.Format("{0:0.00}", totalamt);
    }

    public void SaveRecords()
    {


        //Dim tran As SqlTransaction = Nothing
        //Try
        //    cont()
        //    tran = cls.con.BeginTransaction
        //    cls.cmd.Transaction = tran

        //    cls.cmd.CommandText = "select max(orderno) from orders"
        //    Dim orderno As Integer
        //    If cls.cmd.ExecuteScalar Is DBNull.Value Then
        //        orderno = 1
        //    Else
        //        orderno = cls.cmd.ExecuteScalar + 1
        //    End If


        //    cls.cmd.CommandText = "insert into Orders([OrderNo], [OrderDate], [UserId], [UserName], [ItemCode], [CategoryCode], [Quantity], [Rate], [NetTotal], [OrderAccepted]) values(" & orderno & ",'" & Format(DateTime.Today, "MM-dd-yyyy") & "'," & Session("doctorid") & ",'" & Session("username") & "'," & D2.SelectedItem.Value & "," & D1.SelectedItem.Value & "," & T4.Text & "," & D3.SelectedItem.Text & "," & T9.Text & ",0)"

        //    If cls.cmd.ExecuteNonQuery() > 0 Then

        //        cls.cmd.CommandText = "Update ItemStock Set StockAvailable=StockAvailable-" & Val(T4.Text) & " Where ItemCode=" & D2.SelectedItem.Value & " and Rate=" & D3.SelectedItem.Value & ""
        //        cls.cmd.ExecuteNonQuery()

        //        tran.Commit()

        //        Label5.Text = "Item Order Details Are Successfully Saved"

        //    Else
        //        Label5.Text = "Item Order Details are Not Saved"
        //    End If


        //Catch ex As Exception
        //    Label5.Text = ex.Message
        //    Try
        //        tran.Rollback()
        //    Catch ex1 As Exception

        //    End Try
        //Finally
        //    close()
        //End Try
    }


    protected void Page_Load(object sender, System.EventArgs e)
    {

        if (Page.IsPostBack == false)
        {
            //Session["ShoppingItems"] = new List<ItemRecord>();
        //    Session["ItemCodes"] = new List<string>();
            Session["ItemNames"] = new List<string>();
            Session["ItemQty"] = new List<string>();
            Session["ItemRate"] = new List<string>();
            Session["ItemTotal"] = new List<string>();


            //  txtAddress.Text = Session["address"].ToString();
            DropDownList1.Items.Clear();
            DropDownList1.Items.Add("MasterCard");
            DropDownList1.Items.Add("VISA");
            DropDownList1.Items.Add("Amex");
            DropDownList1.Items.Add("DinersClub");
            DropDownList1.Items.Add("enRoute");
            DropDownList1.Items.Add("Discover");
            DropDownList1.Items.Add("JCB");

            if (cls.con.State != ConnectionState.Open) cls.con.Open();


            cls.cmd.CommandText = "select ShopKeeperId,UserName From ShopKeepers Where City='" + Session["city"].ToString()+ "'";

            SqlDataReader r = null;
            r = cls.cmd.ExecuteReader();
            ListItem li = null;
            D1.Items.Clear();
            D1.Items.Add("select");
            while (r.Read())
            {
                li = new ListItem();
                li.Text = r[1].ToString();
                li.Value = r[0].ToString();
                D1.Items.Add(li);
            }

            r.Close();


            cls.cmd.CommandText = "select ShopKeeperId,UserName From ShopKeepers Where City<>'" + Session["city"].ToString() + "'";

         
            r = cls.cmd.ExecuteReader();
           

            while (r.Read())
            {
                li = new ListItem();
                li.Text = r[1].ToString();
                li.Value = r[0].ToString();
                D1.Items.Add(li);
            }

            r.Close();




        }
    }


    protected void D1_SelectedIndexChanged(object sender, System.EventArgs e)
    {
        try
        {
            cls.cmd.CommandText = "select ItemName,Rate from OrderToFarmerTrans Where  OrderNo in (Select OrderNo From OrderToFarmerMaster Where ShopKeeperId='" + D1.SelectedItem.Value + "' and DeliveryMade=1) Group By ItemName,Rate";
            SqlDataReader r = null;
            r = cls.cmd.ExecuteReader();
            ListItem li = default(ListItem);
            D2.Items.Clear();

            li = new ListItem();
            li.Text = "Select";
            li.Value = "Select";
            D2.Items.Add(li);
            while (r.Read())
            {
                li = new ListItem();
                li.Text = r[0].ToString() + ":" + r[1].ToString();
                li.Value = r[0].ToString();
                D2.Items.Add(li);
            }

            r.Close();

        }
        catch (Exception ex)
        {
        }

    }

    protected void D2_SelectedIndexChanged(object sender, System.EventArgs e)
    {
        try
        {
            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select Rate From OrderToFarmerTrans Where ItemName='" + D2.SelectedItem.Value + "'";
            SqlDataReader r = null;
            r = cls.cmd.ExecuteReader();
            DropDownList2.Items.Clear();
//            DropDownList3.Items.Clear();
            double upafterdisc = 0;
            while (r.Read())
            {
                DropDownList2.Items.Add(r[0].ToString());
               // upafterdisc = double.Parse(r[0].ToString()) - double.Parse(r[0].ToString()) * (double.Parse(r[1].ToString()) / 100.0);
               // DropDownList3.Items.Add(upafterdisc.ToString());
            }
            r.Close();
            //cls.cmd.CommandText = "Select FileName From Items Where ItemCode='" + D2.SelectedItem.Value + "'";
            //r = cls.cmd.ExecuteReader();


            //if (r.Read())
            //{
            //    HyperLink1.Text = r[0].ToString();
            //    HyperLink1.NavigateUrl =  r[0].ToString();
            //}
            //r.Close();


        }
        catch (Exception ex)
        {
            Label5.Text = ex.Message;

        }
    }



    protected void Button3_Click(object sender, System.EventArgs e)
    {

        decimal total = default(decimal);
        total = decimal.Parse(DropDownList2.SelectedItem.Text) * decimal.Parse(T4.Text);
        T9.Text = String.Format("{0:0.00}", total);

    }




    protected void Button2_Click(object sender, System.EventArgs e)
    {
        if (cls.con.State != System.Data.ConnectionState.Open)
            cls.con.Open();
        cls.cmd.CommandText = "Select max(orderno) from OrderToShopKeeperMaster";
        int orderno = 0;
        if (object.ReferenceEquals(cls.cmd.ExecuteScalar(), DBNull.Value))
        {
            orderno = 1;
        }
        else
        {
            orderno = int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1;
        }


        cls.cmd.CommandText = "Insert into OrderToShopKeeperMaster(OrderNo,OrderDate,ShopKeeperId,CustomerId,UserName,CreditCardType,CreditCardNo,ValidFrom,ValidTo,BankName,BranchName,Amount,Address,ApproveOrder) Values (" + orderno + ",'" + String.Format("{0:MM-dd-yyyy}", DateTime.Today) + "','" + D1.SelectedItem.Value  + "','" + Session["customerid"].ToString() +"','"+ Session["username"] + "','" + DropDownList1.SelectedItem.Text + "','" + txtCCNo.Text + "','" + TextBox1.Text + "','" + TextBox2.Text + "','" + txtBankName.Text + "','" + txtBranchName.Text + "'," + decimal.Parse(TextBox5.Text) + ",'" + txtAddress.Text + "',0)";


        if (cls.cmd.ExecuteNonQuery() > 0)
        {
            //    List<ItemRecord> al = (List<ItemRecord>)Session["ShoppingItems"];
            int cnt = 0;
            cnt = 1;

          //  List<string> ic = (List<string>)Session["ItemCodes"];
            List<string> inames = (List<string>)Session["ItemNames"];
            List<string> iq = (List<string>)Session["ItemQty"];
            List<string> ir = (List<string>)Session["ItemRate"];
            List<string> it = (List<string>)Session["ItemTotal"];

            for (int i = 0; i < inames.Count; i++)
            //  foreach (ItemRecord ir in al)
            {

                //ItemRecord ir = (ItemRecord)ir1;
                //cls.cmd.CommandText = "Insert into OrderTrans (OrderNo,SNo,BrickCode,Quantity,Rate,Total) Values(" + orderno + "," + cnt + ",'" + ir.ItemCode + "'," + ir.Qty + "," + ir.Rate + "," + ir.Total + ")";
                cls.cmd.CommandText = "Insert into OrderToShopKeeperTrans (OrderNo,SNo,ItemName,Quantity,Rate,Total) Values(" + orderno + "," + cnt + ",'" + inames[i] + "'," + iq[i] + "," + ir[i] + "," + it[i] + ")";
                cls.cmd.ExecuteNonQuery();

                cnt += 1;
            }
        }
        Label5.Text = "Payment Confirmed. Products will be sent to you.";
    }


    protected void GridView1_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        /* ((DataTable)Session["dt"]).Rows[e.RowIndex].Delete();

         ((ArrayList)Session["ShoppingItems"]).RemoveAt(e.RowIndex);
         GridView1.DataSource = Session["dt"];
         GridView1.DataBind();
         Calctotal();
 */
    }
    public orderbycustomer()
    {
        Load += Page_Load;
    }





    protected void Button4_Click(object sender, EventArgs e)
    {
        Response.Redirect("paypalpayment.aspx");
    }
    protected void T4_TextChanged(object sender, EventArgs e)
    {
        if (T4.Text != "")
        {
            decimal total = default(decimal);
            total = decimal.Parse(DropDownList2.SelectedItem.Text) * decimal.Parse(T4.Text);
            T9.Text = String.Format("{0:0.00}", total);
        }
    }
    protected void DropDownList2_SelectedIndexChanged(object sender, EventArgs e)
    {


    }
    protected void DropDownList3_SelectedIndexChanged(object sender, EventArgs e)
    {
        /*if (T4.Text != "")
        {
            decimal total = default(decimal);
            total = decimal.Parse(DropDownList3.SelectedItem.Text) * decimal.Parse(T4.Text);
            T9.Text = String.Format("{0:0.00}", total);
        }*/
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {

    }
}
