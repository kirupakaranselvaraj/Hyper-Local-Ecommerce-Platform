<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ViewDelivery.aspx.cs" Inherits="ViewDelivery" %>

<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Brick Delivery</title> 
   <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc2:customerleftmenu ID="Customerleftmenu1" runat="server" />
    &nbsp;</td><td  valign='top' style="height: 423px">
<table class='tbl' border='0' width='400' height='400'>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="Brick Delivery List"></asp:Label>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                DataKeyNames="RefNo" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="800px">
                <RowStyle BackColor="#E3EAEB" />
                <Columns>
                    <asp:BoundField DataField="RefNo" HeaderText="RefNo" ReadOnly="True" SortExpression="RefNo" />
                    <asp:BoundField DataField="EntryDate" HeaderText="EntryDate" ReadOnly="True" SortExpression="EntryDate" />
                    <asp:BoundField DataField="VehicleID" HeaderText="VehicleID" SortExpression="VehicleID" />
                    <asp:BoundField DataField="LaborCode" HeaderText="LaborCode" SortExpression="LaborCode" />
                    <asp:BoundField DataField="DispatchFrom" HeaderText="DispatchFrom" SortExpression="DispatchFrom" />
                    <asp:BoundField DataField="CustomerId" HeaderText="CustomerId" SortExpression="CustomerId" />
                    <asp:BoundField DataField="BrickQty" HeaderText="BrickQty" SortExpression="BrickQty" />
                    <asp:BoundField DataField="Remarks" HeaderText="Remarks" SortExpression="Remarks" />
                </Columns>
                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <EditRowStyle BackColor="#7C6F57" />
                <AlternatingRowStyle BackColor="White" />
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
        SelectCommand="SELECT [RefNo],Convert(Varchar(10),[EntryDate],103) As EntryDate,[VehicleID], [LaborCode], [DispatchFrom], [CustomerId], [BrickQty], [Remarks] FROM [OnlineBrick].[dbo].[BrickDelivery]"></asp:SqlDataSource>
</td></tr></table>
</form></body></html>

