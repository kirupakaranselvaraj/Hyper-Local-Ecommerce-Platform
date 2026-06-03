<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApproveOrdersToCustomer.aspx.cs" Inherits="ApproveOrdersToCustomer" %>

<%@ Register Src="shopkeeperleftmenu.ascx" TagName="shopkeeperleftmenu" TagPrefix="uc5" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc3" %>

<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>View Orders/Approve</title> 
   <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc5:shopkeeperleftmenu ID="Shopkeeperleftmenu1" runat="server" />
</td><td  valign='top' style="height: 423px">
<table class='tbl' border='0' width='400' height='400'>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="Approve/Reject Orders List"></asp:Label>
       <asp:GridView ID="GridView1" runat="server" CellPadding="4" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
              Width="800px" OnPageIndexChanging="GridView1_PageIndexChanging" OnRowCommand="GridView1_RowCommand" OnRowDeleting="GridView1_RowDeleting" OnSelectedIndexChanged="GridView1_SelectedIndexChanged">
                <RowStyle BackColor="#E3EAEB" />
                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <EditRowStyle BackColor="#7C6F57" />
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:CommandField SelectText="Approve" ShowSelectButton="True" />
                    <asp:CommandField DeleteText="Reject" ShowDeleteButton="True" />
                </Columns>
            </asp:GridView>
        </td>
    </tr>
    <tr>
        <td align="right" colspan="2" style="height: 53px" valign="top">
            &nbsp;</td>
    </tr>
</table>
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Text="-" Width="93px"></asp:Label>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        SelectCommand="SELECT * From OrderToShopKeeperMaster" DeleteCommand="DELETE FROM OrderToShopKeeperMaster WHERE OrderNo=0"></asp:SqlDataSource>
</td></tr></table>
</form></body></html>

