<%@ Page Language="C#" AutoEventWireup="true" CodeFile="VehicleDispatchList.aspx.cs" Inherits="VehicleDispatchList" %>


<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Vehicle Dispatch List</title> 
   <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
</td><td  valign='top' style="height: 423px">
<table class='tbl' border='0' width='400' height='400'>
    <tr>
        <td align="left" colspan="2" valign="top" height="30">
            <asp:Label ID="Label1" runat="server" Text="Date From:"></asp:Label>
            <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="left" colspan="2" valign="top" height="30">
            <asp:Label ID="Label2" runat="server" Text="Date To:"></asp:Label>
            &nbsp; &nbsp;&nbsp;
            <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>&nbsp;
            <asp:CheckBox ID="CheckBox1" runat="server" Text="All Dates" />
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" cssclass="btn btn-success" Text="Show" /></td>
    </tr>
    <tr>
        <td align="center" colspan="2" valign="top">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="Vehicle Dispatch List"></asp:Label>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                DataKeyNames="SNo" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="800px" Height="300px">
                <RowStyle BackColor="#E3EAEB" />
                <Columns>
                    <asp:BoundField DataField="SNo" HeaderText="SNo" InsertVisible="False" ReadOnly="True"
                        SortExpression="SNo" />
                    <asp:BoundField DataField="Code" HeaderText="Code" SortExpression="Code" />
                    <asp:BoundField DataField="EntryDate" HeaderText="EntryDate" ReadOnly="True" SortExpression="EntryDate" />
                    <asp:BoundField DataField="ForMonth" HeaderText="ForMonth" SortExpression="ForMonth" />
                    <asp:BoundField DataField="ForYear" HeaderText="ForYear" SortExpression="ForYear" />
                    <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                    <asp:BoundField DataField="PaymentMode" HeaderText="PaymentMode" SortExpression="PaymentMode" />
                    <asp:BoundField DataField="Remarks" HeaderText="Remarks" SortExpression="Remarks" />
                    <asp:BoundField DataField="Type" HeaderText="Type" SortExpression="Type" />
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
        SelectCommand="SELECT [RefNo], [Code], Convert(Varchar(10),[EntryDate],103) As EntryDate, [ForMonth], [ForYear], [Amount], [PaymentMode], Remarks, [Type] FROM [Salary]"></asp:SqlDataSource>
</td></tr></table>
</form></body></html>


