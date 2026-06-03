<%@ Page Language="C#" AutoEventWireup="true" CodeFile="paypalpayment.aspx.cs" Inherits="paypalpayment" %>


<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Payment Page</title> 
   <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>  

<form runat="SERVER" action="https://www.sandbox.paypal.com/cgi-bin/webscr" method="post">
    &nbsp;
    <table style="width: 829px">
        <tr>
            <td colspan="4">
                <uc1:header ID="Header1" runat="server" />
            </td>
        </tr>
        <tr>
            <td>
                <uc2:customerleftmenu ID="Customerleftmenu1" runat="server" />
            </td>
            <td>
<input type="hidden" name="cmd" value="_s-xclick"/></td>
            <td>
<input type="hidden" name="encrypted" value="-----BEGIN PKCS7-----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-----END PKCS7-----
"></td>
            <td>
<input type="image" src="https://www.sandbox.paypal.com/en_US/i/btn/btn_buynowCC_LG.gif" border="0" name="submit" alt="PayPal - The safer, easier way to pay online!"></td>
        </tr>
    </table>
    &nbsp;
<img alt="" border="0" src="https://www.sandbox.paypal.com/en_US/i/scr/pixel.gif" width="1" height="1">
</form>

</body>
</html>
