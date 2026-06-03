<%@ Page Language="C#" AutoEventWireup="true" CodeFile="viewcultivate.aspx.cs" Inherits="viewcultivate" MaintainScrollPositionOnPostback="true" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc3" %>

<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<%@ Register src="shopkeeperleftmenu.ascx" tagname="shopkeeperleftmenu" tagprefix="uc5" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Cultivation Report</title> 
   <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    &nbsp;<uc4:adminleftmenu ID="Adminleftmenu1" runat="server" Visible="false" />
    <uc3:farmerleftmenu ID="Farmerleftmenu1" runat="server" Visible="false" />
    <uc5:shopkeeperleftmenu ID="shopkeeperleftmenu1" runat="server" 
        Visible="False" />
</td><td  valign='top' style="height: 423px">
<table class='tbl' border='0' width='600' height='400'>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="CULTIVATION LIST" CssClass="myheaderforform"></asp:Label></td>
        
        
    </tr>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label1" runat="server" Text="Select Item"></asp:Label><asp:DropDownList
                ID="DropDownList1" runat="server" Width="194px">
            </asp:DropDownList><asp:Button ID="Button1" runat="server" OnClick="Button1_Click"
                Text="Show" />&nbsp;(Or)</td>
    </tr>
    <tr>
        <td align="left" colspan="2" valign="top">
            &nbsp;
            <table style="width: 583px">
                <tr>
                    <td>
                    </td>
                    <td>
            <asp:Label ID="Label4" runat="server" Text="From Date"></asp:Label></td>
                    <td>
            <asp:Label ID="Label5" runat="server" Text="To Date"></asp:Label></td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td>
            <asp:Calendar ID="Calendar1" runat="server"></asp:Calendar>
                    </td>
                    <td>
            <asp:Calendar ID="Calendar2" runat="server"></asp:Calendar>
                        <asp:CheckBox ID="CheckBox1" runat="server" Text="All Dates" /></td>
                </tr>
                <tr>
                    <td>
                    </td>
                    <td align="center" colspan="2">
                        <asp:Button ID="Button2" runat="server" OnClick="Button2_Click"
                Text="Show" /></td>
                </tr>
            </table>
            &nbsp;
        </td>
    </tr>
    <tr>
        <td align="left" colspan="3" valign="top">
            &nbsp;
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CellPadding="4"
                DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="1011px">
                <RowStyle BackColor="#E3EAEB" />
                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <EditRowStyle BackColor="#7C6F57" />
                <AlternatingRowStyle BackColor="White" />
            </asp:GridView>
        &nbsp;&nbsp;
        </td>
    </tr>
    <tr>
        <td align="left" valign="top">
       
            </td>
    </tr>
</table>
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Text="-" Width="93px"></asp:Label>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:cs %>"
        SelectCommand=""></asp:SqlDataSource>
    &nbsp;
 </td></tr></table>
<uc2:customerleftmenu ID="customerleftmenu1" runat="server" Visible="False" />
</form></body></html>

