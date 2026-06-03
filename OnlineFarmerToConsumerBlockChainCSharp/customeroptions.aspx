<%@ Page Language="C#" AutoEventWireup="true" CodeFile="customeroptions.aspx.cs" Inherits="customeroptions" %>

<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id="Head1" runat="server">
    <title>Customer Options</title> 
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc2:customerleftmenu ID="Customerleftmenu1" runat="server" />
    &nbsp;</td><td  valign='top' style="height: 423px">
        &nbsp;
</td></tr></table>
</form></body></html>


