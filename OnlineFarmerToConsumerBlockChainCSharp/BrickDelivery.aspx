<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BrickDelivery.aspx.cs" Inherits="BrickDelivery" %>


<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Brick Delivery</title> 
   <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
</td><td  valign='top' style="height: 423px">
<table  border='0' width='400' height='400' class="table table-striped">
    <tr>
        <td align="center" colspan="2">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="BRICK DELIVERY"></asp:Label></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 29px">
            RefNo</td>
        <td align="left" style="width: 211px; height: 29px">
            <asp:TextBox ID="txtRefNo" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 29px">
            Entry Date</td>
        <td align="left" style="width: 211px; height: 29px">
            <asp:TextBox ID="txtEntryDate" runat="server"></asp:TextBox></td>
    </tr>
<tr><td align='right' style="width: 180px; height: 28px;"><span class='mylabel' style="width: 200px">Vehicle Id</span></td><td align='left' style="width: 211px; height: 28px"><asp:DropDownList cssclass="btn btn-primary" runat='server' id='ddlVehicleId' AutoPostBack="True" >
</asp:DropDownList></td></tr>
    <tr>
        <td align="right" style="width: 180px; height: 28px">
            Driver/Labor &nbsp;Id</td>
        <td align="left" style="width: 211px; height: 28px">
            <asp:DropDownList cssclass="btn btn-primary" runat='server' id='ddldriveId' AutoPostBack="True" >
            </asp:DropDownList></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 24px;">
            Despatch From</td>
        <td align="left" style="width: 211px; height: 24px;">
            <asp:DropDownList cssclass="btn btn-primary" runat='server' id='ddlDespatch'>
                <asp:ListItem>Erode</asp:ListItem>
                <asp:ListItem>Chennai</asp:ListItem>
                <asp:ListItem>Coimbatore</asp:ListItem>
                <asp:ListItem>Salem</asp:ListItem>
            </asp:DropDownList></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 16px;">
            Customer Id</td>
        <td align="left" style="width: 211px; height: 16px;"><asp:DropDownList cssclass="btn btn-primary" runat='server' id='ddlcustomerId' AutoPostBack="True" OnSelectedIndexChanged="ddlcoustomerId_SelectedIndexChanged" >
        </asp:DropDownList></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px">
            Customer Name</td>
        <td align="left" style="width: 211px">
            <asp:TextBox ID="txtCustomerName" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px">
            Address</td>
        <td align="left" style="width: 211px">
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox></td>
    </tr>
<tr><td align='right' style="width: 180px"><span class='mylabel'>Phone</span></td><td align='left' style="width: 211px"><asp:TextBox  runat='server' id='txtPhone'></asp:TextBox></td></tr>
    <tr>
        <td align="right" style="width: 180px">
            Brick Code</td>
        <td align="left" style="width: 211px">
            <asp:DropDownList cssclass="btn btn-primary" runat='server' id='DropDownList1' AutoPostBack="True" >
            </asp:DropDownList></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px">
            Brick Qty</td>
        <td align="left" style="width: 211px">
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox></td>
    </tr>
<tr><td align='right' style="width: 180px; height: 42px;"><span class='mylabel'>Remarks</span></td><td align='left' style="width: 211px; height: 42px;"><asp:TextBox  runat='server' id='txtRemarks' TextMode='MultiLine'></asp:TextBox></td></tr>
    <tr>
        <td align="right" style="width: 180px; height: 53px">
            <asp:Button ID="Button2" runat="server" Text="Add New" OnClick="Button2_Click" cssclass="btn btn-success" /></td>
        <td align="center" style="width: 211px; height: 53px">
            <asp:Button ID="Button1" runat='Server' Text='Save' Width="64px" OnClick="Button1_Click1"></asp:Button></td>
    </tr>
    <tr>
        <td align="center" style="height: 53px;" colspan="2">
            <asp:Label ID="Label5" runat="server" Text="Select Ref. No" Width="188px"></asp:Label>
            <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList2" runat="server" Width="280px" DataSourceID="SqlDataSource2" DataTextField="RefNo" DataValueField="RefNo">
            </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
    </tr>
    <tr>
        <td align="right" colspan="2" style="height: 53px">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                DataKeyNames="RefNo" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="3px">
                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <Columns>
                    <asp:BoundField DataField="RefNo" HeaderText="RefNo" ReadOnly="True" SortExpression="RefNo" />
                    <asp:BoundField DataField="EntryDate" HeaderText="EntryDate" ReadOnly="True" SortExpression="EntryDate" />
                    <asp:BoundField DataField="VehicleID" HeaderText="VehicleID" SortExpression="VehicleID" />
                    <asp:BoundField DataField="LaborCode" HeaderText="LaborCode" SortExpression="LaborCode" />
                    <asp:BoundField DataField="DispatchFrom" HeaderText="DispatchFrom" SortExpression="DispatchFrom" />
                    <asp:BoundField DataField="CustomerId" HeaderText="CustomerId" SortExpression="CustomerId" />
                    <asp:BoundField DataField="BrickCode" HeaderText="BrickCode" SortExpression="BrickCode" />
                    <asp:BoundField DataField="BrickQty" HeaderText="BrickQty" SortExpression="BrickQty" />
                    <asp:BoundField DataField="Remarks" HeaderText="Remarks" SortExpression="Remarks" />
                </Columns>
                <RowStyle BackColor="#E3EAEB" />
                <EditRowStyle BackColor="#7C6F57" />
                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <AlternatingRowStyle BackColor="White" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT RefNo From BrickDelivery"></asp:SqlDataSource><asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                SelectCommand="SELECT [RefNo],Convert(Varchar(10), [EntryDate], 103) AS EntryDate,[VehicleID], [LaborCode], [DispatchFrom], [CustomerId], [BrickCode], [BrickQty], [Remarks] From BrickDelivery"></asp:SqlDataSource>
            &nbsp;
        </td>
    </tr>
</table>
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Text="-" Width="93px"></asp:Label></td></tr></table>
</form></body></html>

