<%@ Control Language="C#" AutoEventWireup="true" CodeFile="header.ascx.cs" Inherits="header" %>
<center>
<table width="100%" cellpadding="0" cellspacing="0">
<tr>
<td align="center">
<!--<img src="images/myheader.jpg" class="img-rounded"  width="990" height="80px"/>-->
<h1>
HYPERLOCAL E-COMMERCE PLATFORM
</h1>
</td></tr></table>
<p align="center">
    <asp:MultiView ID="MultiView1" runat="server">
        <asp:View ID="View1" runat="server">
            <table style="width: 100%">
                <tr>
                    <td>
                    <a class="toplink" href="default.aspx"><span style="font-size: 10pt">Home</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="farmer.aspx"><span style="font-size: 10pt">New Farmer</span></a>
                    </td>
                     <td>
                    <a class="toplink" href="shopkeeper.aspx"><span style="font-size: 10pt">New ShopKeeper</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="customer.aspx"><span style="font-size: 10pt">New Customer</span></a>

                    </td>
                    <td>
                    <a class="toplink" href="AdminLogin.aspx"><span style="font-size: 10pt">Login</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="contactus.aspx"><span style="font-size: 10pt">Contact Us</span></a>
                    </td>
                </tr>
                
            </table>
        </asp:View>
        <asp:View ID="View2" runat="server">
        <table style="width: 100%">
                <tr>
                    <td>
                    <a class="toplink" href="default.aspx"><span style="font-size: 10pt">Home</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="farmer.aspx"><span style="font-size: 10pt">New Farmer</span></a>
                    </td>
                       <td>
                    <a class="toplink" href="shopkeeper.aspx"><span style="font-size: 10pt">New ShopKeeper</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="customer.aspx"><span style="font-size: 10pt">New Customer</span></a>

                    </td>
                    <td>
                    <a class="toplink" href="logout.aspx"><span style="font-size: 10pt">Logout</span></a>
                    </td>
                    <td>
                    <a class="toplink" href="contactus.aspx"><span style="font-size: 10pt">Contact Us</span></a>
                    </td>
                </tr>
                
            </table>
        </asp:View>
    </asp:MultiView>
    &nbsp;<span
    style="font-size: 12pt"> &nbsp; </span>


<span
    style="font-size: 12pt"> &nbsp; &nbsp;</span>
      &nbsp; &nbsp;
        </p></center>
