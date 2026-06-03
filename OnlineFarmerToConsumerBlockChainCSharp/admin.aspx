<%@ Page Language="C#" AutoEventWireup="false" CodeFile="admin.aspx.cs" Inherits="admin" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc1" %>

<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc2" %>


<%@ Register Src="footer.ascx" TagName="footer" TagPrefix="uc3" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
      <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
  <title>Administrator Options</title>    
</head>
<body > 
    <form id="form1" runat="server">  &nbsp;<uc2:header ID="Header1" runat="server" />
                <table  border="0" class="table" width="100%">
                    <tr>
                        <td align="left" valign="top">
                            <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
                            <br />
                            <br />
                            <br />
                            
                            </td>
                    </tr>
                    <tr>
                        <td colspan="1">
                            <uc3:footer ID="Footer1" runat="server" />
                        </td>
                    </tr>
                </table>


    </form>        
    
  
    
</body>
</html>
