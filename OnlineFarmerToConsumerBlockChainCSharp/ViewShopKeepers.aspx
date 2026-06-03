<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewShopKeepers.aspx.cs" Inherits="ViewShopKeepers" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc3" %>
<%@ Register Src="shopkeeperleftmenu.ascx" TagName="shopkeeperleftmenu" TagPrefix="uc5" %>

<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Shop Keepers List</title> 
   <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    &nbsp;<uc4:adminleftmenu ID="Adminleftmenu1" runat="server" Visible="false" />
    <uc3:farmerleftmenu ID="Farmerleftmenu1" runat="server" Visible="false" />
    <uc5:shopkeeperleftmenu ID="Shopkeeperleftmenu1" runat="server" Visible="false" />
    <uc2:customerleftmenu ID="Customerleftmenu1" runat="server" Visible="false" />
</td><td  valign='top' style="height: 423px">
<table class='tbl' border='0' width='400' height='400'>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="SHOP KEEPERS LIST" CssClass="myheaderforform"></asp:Label></td>
    </tr>
    <tr>
        <td align="left" colspan="2" valign="top">
            <asp:Label ID="Label1" runat="server" Text="Select City"></asp:Label><asp:DropDownList
                ID="DropDownList1" runat="server" Width="194px">
            </asp:DropDownList><asp:Button ID="Button1" runat="server" OnClick="Button1_Click"
                Text="Show" />&nbsp;<asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="True" CellPadding="4"
                DataKeyNames="ShopKeeperId" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="800px">
                <RowStyle BackColor="#E3EAEB" />
                <Columns>
                    
                </Columns>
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
        <td align="right" colspan="2" style="height: 53px; width: 805px;" valign="top">
           
            &nbsp;</td>
    </tr>
    <tr>
        <td align="left" valign="top">
         <asp:Panel ID="Panel1" runat="server" Width="800">
             <asp:Label ID="Label3" runat="server" CssClass="myheaderforform" Text="UPDATE APPROVAL STATUS"></asp:Label><br />
             &nbsp;<asp:Label ID="Label2" runat="server" Text="Select Shop Keeper Id"></asp:Label>
            <asp:DropDownList ID="DropDownList2" runat="server" Width="194px">
            </asp:DropDownList>
             <asp:Button ID="Button4" runat="server" OnClick="Button2_Click" Text="APPROVE" />
             <asp:Button ID="Button5" runat="server" OnClick="Button3_Click" Text="REJECT" /></asp:Panel>
            </td>
    </tr>
</table>
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Text="-" Width="93px"></asp:Label>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:cs %>"
        SelectCommand=""></asp:SqlDataSource>
    &nbsp;
 </td></tr></table>
</form></body></html>

