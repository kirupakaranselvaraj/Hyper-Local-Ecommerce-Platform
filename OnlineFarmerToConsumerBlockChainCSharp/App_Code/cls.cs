using System;
using System.Data;
using System.Data.SqlClient; //To connect to sqlserver
using System.Configuration;
using System.Web;
using System.Net;
using System.Net.Mail;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;

/// <summary>
/// Summary description for cls
/// </summary>
public class cls
{

           //connection string

        //windows authentication
    public static SqlConnection con = new SqlConnection("server=Asus\\SQLEXPRESS;database=Onlineagricultureblockchain;integrated security=true");


    //sql mixedmode authentication
    //public static SqlConnection con = new SqlConnection("server=amman;database=Onlineagricultureblockchain;user id=sa;password=123");


    public static SqlCommand cmd = new SqlCommand("", con);

    public static SqlDataAdapter da = new SqlDataAdapter(cmd);
    public cls()
    {

    }
          public static void insertblockchainrecord(String textbox1text, String accesstype)
    {
        try
    {
            cls.cmd.CommandText = "Select Count(*) From BlockChain";
            int psno ;
            int sno ;
            sno =int.Parse(cls.cmd.ExecuteScalar().ToString()) + 1;

            psno = sno - 1;
            if (psno == -1 )
            {psno = 0;
            }
            
            cls.cmd.CommandText = "Select  HashKeyValue From BlockChain Where SNo=" + psno.ToString();
            String msg= "";
            String hash="";
            
            if (cls.cmd.ExecuteScalar() ==null)
            {
                hash = "";
            }
            else
            {hash = cls.cmd.ExecuteScalar().ToString();
            }
            
            msg = cls.OneWayEncrpyt(textbox1text + "^" + String.Format("{0:MM-dd-yyyy}", DateTime.Now) + "^" + hash);
            msg = msg.Replace("'", "''");
            cls.cmd.CommandText = "Insert into BlockChain (EntryTime,AccessType,HashKeyValue,SNo,PreviousSNo) Values ('" + String.Format("{0:MM-dd-yyyy hh:mm:ss tt}", DateTime.Now) + "','" +  accesstype + "','" + msg + "','" +  sno.ToString() + "','" + psno.ToString() + "')";
            cls.cmd.ExecuteNonQuery();
    }
        catch (Exception exception)
{
}

    }
    
    public static void SMSSend(string tomobileno, string messagebody)
    {
        String smsusername = "manimathaw";
        String smspassword = "73570059";// "43184449";

        HttpWebRequest wreq = (HttpWebRequest)WebRequest.Create("http://india.timessms.com/http-api/receiverall.asp?username=" + smsusername + "&password=" + smspassword + "&sender=Demo&cdmasender=9003932064&to=" + tomobileno + "&message=" + messagebody);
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
    public static String OneWayEncrpyt(String toEncrypt)
    {
        byte[] data = System.Text.Encoding.ASCII.GetBytes(toEncrypt);
        data = new System.Security.Cryptography.SHA256Managed().ComputeHash(data);
        return System.Text.Encoding.ASCII.GetString(data);
    }

    /*
        protected void Button1_Click(object sender, EventArgs e)
        {
            send("userid", "password", TextBox2.Text, TextBox1.Text);
        }
        public void send(string uid, string password, string message, string no)
        {
            HttpWebRequest myReq =
            (HttpWebRequest)WebRequest.Create("http://ubaid.tk/sms/sms.aspx?uid=" + uid + "&pwd=" + password +
            "&msg=" + message + "&phone=" + no + "&provider=way2sms");

            HttpWebResponse myResp = (HttpWebResponse)myReq.GetResponse();
            System.IO.StreamReader respStreamReader = new System.IO.StreamReader(myResp.GetResponseStream());
            string responseString = respStreamReader.ReadToEnd();
            respStreamReader.Close();
            myResp.Close();
        }
    */
}