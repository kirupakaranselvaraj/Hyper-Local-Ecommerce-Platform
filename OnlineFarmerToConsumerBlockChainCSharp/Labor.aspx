<%@ Page Language="C#" AutoEventWireup="false" CodeFile="Labor.aspx.cs" Inherits="Labor" %>



<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns='http://www.w3.org/1999/xhtml'>
<head id='head1' runat='server'><title>Labor Details</title> 
   <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head><body>
<form runat='Server' id='form1'>
<table width='100%' border='0'><tr><td colspan='2' style="height: 131px"> <uc1:header ID='Header1' runat='server'/></td><td style="height: 131px"></tr>
<tr><td valign='top' style="height: 423px">
    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
</td><td  valign='top' style="height: 423px">
<table class='table table-striped' border='0' width='400' height='400' >
    <tr>
        <td align="center" colspan="2">
            <asp:Label ID="Label26" runat="server" Font-Bold="True" Font-Size="13pt" Text="LABOR DETAILS"></asp:Label></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 29px">
            Labor Code</td>
        <td align="left" style="width: 211px; height: 29px">
            <asp:TextBox ID="txtLaborCode" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px; height: 29px">
            Labor Name</td>
        <td align="left" style="width: 211px; height: 29px">
            <asp:TextBox ID="txtLaborName" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px">
            Age</td>
        <td align="left" style="width: 211px">
            <asp:TextBox ID="txtAge" runat="server"></asp:TextBox></td>
    </tr>
    <tr>
        <td align="right" style="width: 180px">
            Address</td>
        <td align="left" style="width: 211px">
            <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine"></asp:TextBox></td>
    </tr>
<tr><td align='right' style="width: 180px; height: 15px;"><span class='mylabel'>Phone</span></td><td align='left' style="width: 211px; height: 15px;"><asp:TextBox  runat='server' id='txtPhone'></asp:TextBox></td></tr>
<tr><td align='right' style="width: 180px"><span>Wage/Day</span></td><td align='left' style="width: 211px"><asp:TextBox  runat='server' id='txtSalary'></asp:TextBox></td></tr>
    <tr>
        <td align="right" style="width: 180px; height: 53px;">
            <asp:Button ID="Button2" runat="server" Text="Add New" OnClick="Button2_Click" cssclass="btn btn-success" /></td>
        <td align="center" style="width: 211px; height: 53px">
            <asp:Button ID="Button1" runat='Server' Text='Save' Width="64px" OnClick="Button1_Click"></asp:Button></td>
    </tr>
    <tr>
        <td align="center" colspan="2" style="height: 53px">
            <asp:Label ID="Label5" runat="server" Text="Select Labor Code" Width="188px"></asp:Label><asp:DropDownList
                ID="DropDownList2" runat="server" Width="280px">
            </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
    </tr>
    <tr>
        <td align="right" colspan="2" style="height: 53px">
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                DataKeyNames="LaborCode" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                Width="800px">
                <RowStyle BackColor="#E3EAEB" />
                <Columns>
                    <asp:BoundField DataField="LaborCode" HeaderText="LaborCode" ReadOnly="True" SortExpression="LaborCode" />
                    <asp:BoundField DataField="LaborName" HeaderText="LaborName" SortExpression="LaborName" />
                    <asp:BoundField DataField="Age" HeaderText="Age" SortExpression="Age" />
                    <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                    <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" SortExpression="MobileNo" />
                    <asp:BoundField DataField="Wage" HeaderText="Wage" SortExpression="Wage" />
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
</table>
    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Text="-" Width="93px"></asp:Label>
    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
        SelectCommand="SELECT * FROM [Labor]"></asp:SqlDataSource>
</td></tr></table>
</form></body></html>
