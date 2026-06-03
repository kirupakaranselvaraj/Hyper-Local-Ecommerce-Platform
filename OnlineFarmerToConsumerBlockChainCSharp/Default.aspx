<%@ Page Language="C#" AutoEventWireup="false" CodeFile="adminoptions.aspx.cs" Inherits="adminoptions" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc3" %>

<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Home Page</title> 
       <link rel="stylesheet" type="Text/css" href="mystyle.css">
 
</head>

<body leftmargin="0" topmargin="0" bgcolor="">
    <form id="form1" runat="server">
    <div>  <uc1:header ID="Header1" runat="server" />
    <center>
    <table width="100%" >
   
    <tr>
   
    <td style="height: 275px">
    
        <table align="center" width="100%">
            <tr>
                <td align="center" colspan="1" rowspan="3" valign="top" style="width:10%">
                    <asp:Image ID="Image3" runat="server" Height="400px" 
                        ImageUrl="~/images/ecom1.jpg" Width="400px" />
                </td>
            </tr>
           
        </table>
        <center>
      <!--  <asp:Image ID="Image1" runat="server" Height="380px" ImageUrl="~/images/homeblockchain.jpg"
            Width="600px" />
        <asp:Image ID="Image2" runat="server" Height="380px" ImageUrl="~/images/homeblockchain2.jpg"
            Width="600px" />
            -->
            Hyper Sales Ecommerce is a dynamic online platform that revolutionizes the way consumers shop. With an extensive product catalog spanning various categories, from electronics to fashion, it offers a seamless shopping experience. The platform leverages cutting-edge technology, personalized recommendations, and secure payment gateways to enhance customer satisfaction. 
            <br />
            Whether you’re a tech enthusiast or a fashion-forward individual, Hyper Sales Ecommerce caters to your needs, making shopping convenient, efficient, and enjoyable. 
            </center>
            </td>
            
    </tr>
    </table>
        </center>
    </div>

    </form>
</body>
</html>
