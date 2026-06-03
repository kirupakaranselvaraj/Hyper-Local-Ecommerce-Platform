using Microsoft.VisualBasic;
using System;
using System.Net;
using System.Net.Mail;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Diagnostics;
using System.Data.SqlClient;
partial class shopkeeper : System.Web.UI.Page
{
    protected void Button1_Click(object sender, System.EventArgs e)
    {
        //SqlTransaction tran = null;
        try
        {
            //Dim d As Date = DateTime.ParseExact(S2.Text, "dd/MM/yyyy", Nothing)

            //        Dim f As Date = DateTime.ParseExact(S9.Text, "dd/MM/yyyy", 
            //    Nothing)

            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            //cls.cmd.CommandText = "Select max(shopkeeperid) from shopkeepers";
            //String did ="";
            //if (object.ReferenceEquals(cls.cmd.ExecuteScalar(), DBNull.Value))
            //{
            //    did ="C001"
            //}
            //else
            //{
            //    did ="C00" +(int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1);
            //}

            Random rn = new Random();
            String pin = rn.Next(1, 10000).ToString();

            Random rn1 = new Random();
            string pass = "ABC" + rn1.Next(1, 10000).ToString();

            cls.cmd.CommandText = "insert into shopkeepers([shopkeeperid], [UserName], [shopkeeperName], [Street], [Address], [City], [PhoneNo], [MailId], [BankName], [BankBranch],BankAcccountNo, Password,EntryDate,Activated,Photo) values('" + TextBox1.Text + "','" + S1.Text + "','" + S2.Text + "','" + S3.Text + "','" + S5.Text + "','" + S6.Text + "'," + S8.Text.ToString() + ",'" + S9.Text + "','" + TextBox5.Text + "','" + TextBox6.Text + "','" + TextBox2.Text + "','" + pass + "','" + String.Format("{0:MM-dd-yyyy}", DateTime.Today) + "',0,'" + TextBox1.Text + ".jpg')";

            if (cls.cmd.ExecuteNonQuery() > 0)
            {
                cls.insertblockchainrecord(TextBox1.Text + "," + S1.Text, "ShopKeeperCreation");
                if (FileUpload1.PostedFile == null)
                {
                }
                else
                {
                    try
                    {
                        FileUpload1.PostedFile.SaveAs(Server.MapPath(".") + "\\shopkeeperimages\\" + TextBox1.Text + ".jpg");
                    }
                    catch (Exception ex)
                    {
                    }

                }

                //SMSSend(S8.Text, pin.ToString());

                //MailSend(S9.Text, "Security Code", "Your security code from user activation is " + pin + "<BR/>" + "Your Password is " + pass);
                Label5.Text = "Shopkeeper Registration Details Are Successfully Saved with Password" + pass;
                //clear()

            }
            else
            {
                Label5.Text = "Shopkeeper Registration Details are Not Saved";
            }
        }
        catch (Exception ex)
        {
            Label5.Text = ex.Message;

        }
        finally
        {
            cls.con.Close();
        }
    }
    public static void SMSSend(string tomobileno, string messagebody)
    {
        String smsusername = "karthi90";
        String smspassword = "9431007";// "43184449";

        HttpWebRequest wreq = (HttpWebRequest)WebRequest.Create("http://india.timessms.com/http-api/receiverall.asp?username=" + smsusername + "&password=" + smspassword + "&sender=Demo&cdmasender=9047885085&to=" + tomobileno + "&message=" + messagebody);
        HttpWebResponse wresp = (HttpWebResponse)wreq.GetResponse();
        System.IO.StreamReader sr = new System.IO.StreamReader(wresp.GetResponseStream());
        sr.ReadToEnd();
        sr.Close();

    }
    public static string MailSend(string toaddress, string subject, string messagebody)
    {
        try
        {
            SmtpClient c = new SmtpClient();
            NetworkCredential net1 = new NetworkCredential("softpromstest@gmail.com", "qwert!@#$%");
            c.UseDefaultCredentials = false;
            c.Credentials = net1;
            c.EnableSsl = true;
            c.Host = "smtp.gmail.com";

            //  SqlDataReader r;

            MailMessage objMailMessage = new MailMessage();
            MailAddress fromaddr = new MailAddress("softpromstest@gmail.com");
            objMailMessage.From = fromaddr;
            objMailMessage.Subject = subject;
            objMailMessage.Body = messagebody;
            objMailMessage.IsBodyHtml = true;
            MailAddress toaddr = new MailAddress(toaddress);
            objMailMessage.To.Add(toaddr);
            c.Send(objMailMessage);

            return "Mail Sent";

        }
        catch (Exception ex)
        {
            return ex.Message;
        }

    }
    protected void Page_Load(object sender, System.EventArgs e)
    {
        if (Page.IsPostBack == false)
        {
            if (cls.con.State != ConnectionState.Open) cls.con.Open();
            cls.cmd.CommandText = "Select count(shopkeeperid) from shopkeepers";
            string did = "";
            if (object.ReferenceEquals(cls.cmd.ExecuteScalar(), DBNull.Value))
            {
                did = "S001";
            }
            else
            {
                did = "S00" + (int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1);
            }
            TextBox1.Text = did;
            //S2.Text = String.Format("{0:dd/MM/yyyy}",DateTime.Today );
            //        S9.Text = Format(DateTime.Today, "dd/MM/yyyy")

        }
    }

    protected void Button3_Click(object sender, System.EventArgs e)
    {
        Response.Redirect("default.aspx");
    }

}