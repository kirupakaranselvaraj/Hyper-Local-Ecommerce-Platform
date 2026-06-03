<%@ Page Language="C#" AutoEventWireup="true" CodeFile="shopkeeperoptions.aspx.cs" Inherits="shopkeeperoptions" %>

<%@ Register Src="shopkeeperleftmenu.ascx" TagName="shopkeeperleftmenu" TagPrefix="uc4" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc2" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc3" %>

<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Farmer Options</title> 
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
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
                <td align="left" colspan="1" rowspan="3" valign="top" style="width:10%">
                    <uc4:shopkeeperleftmenu ID="Shopkeeperleftmenu1" runat="server" />
                </td>
            </tr>
           
        </table>
     
    
    
    
    </td>
    </tr>
    </table>
        </center>
    </div>

    </form>
</body>
</html>
