<%@ Page Language="VB" AutoEventWireup="false" CodeFile="viewenquiries.aspx.vb" Inherits="viewenquiries" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc3" %>



<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>
<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc2" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>View Enquiries</title>
    <link href="mystyle.css" rel="stylesheet" type="text/css" />
</head>
<body>
    <form id="form1" runat="server">
    <div>
        <table style="width: 100%">
            <tr>
                <td colspan="2" style="width: 150px">
                    <uc1:header ID="Header1" runat="server" />
                </td>
            </tr>
            <tr>
                <td valign="top">
                    <uc3:adminleftmenu ID="Adminleftmenu1" runat="server" />
                </td>
                <td>
                         <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="14pt" Text="ENQUIRY LIST"></asp:Label><br />
                    <asp:Label ID="Label1" runat="server" Text="Enter Date [dd/MM/yyyy]"></asp:Label>
                    &nbsp;&nbsp;
                    <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                    <asp:Button ID="Button1" runat="server" Text="Show" Font-Bold="True" />
                    <asp:CheckBox ID="CheckBox1" runat="server" Text="All Dates" /><br />
                    <asp:Label ID="Label2" runat="server" Font-Bold="True" Font-Size="14pt" Text="-"></asp:Label>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" BackColor="LightGoldenrodYellow"
                        BorderColor="Tan" BorderWidth="1px" CellPadding="2" DataKeyNames="EnquiryId"
                        DataSourceID="SqlDataSource1" ForeColor="Black" GridLines="None" Width="800px">
                        <Columns>
                            <asp:BoundField DataField="EnquiryId" HeaderText="EnquiryId" ReadOnly="True" SortExpression="EnquiryId" />
                            <asp:BoundField DataField="EnquiryDate" HeaderText="EnquiryDate" SortExpression="EnquiryDate" />
                            <asp:BoundField DataField="ContactName" HeaderText="ContactName" SortExpression="ContactName" />
                            <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                            <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" SortExpression="MobileNo" />
                            <asp:BoundField DataField="Phone" HeaderText="Phone" SortExpression="Phone" />
                            <asp:BoundField DataField="EMailId" HeaderText="EMailId" SortExpression="EMailId" />
                            <asp:BoundField DataField="EnquiryAbout" HeaderText="EnquiryAbout" SortExpression="EnquiryAbout" />
                            <asp:BoundField DataField="EnquiryDescription" HeaderText="EnquiryDescription" SortExpression="EnquiryDescription" />
                        </Columns>
                        <FooterStyle BackColor="Tan" />
                        <PagerStyle BackColor="PaleGoldenrod" ForeColor="DarkSlateBlue" HorizontalAlign="Center" />
                        <SelectedRowStyle BackColor="DarkSlateBlue" ForeColor="GhostWhite" />
                        <HeaderStyle BackColor="Tan" Font-Bold="True" />
                        <AlternatingRowStyle BackColor="PaleGoldenrod" />
                    </asp:GridView>
                </td>
            </tr>
            <tr>
                <td>
                </td>
                <td>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:OnlineFarmerConnectionString %>"
                        SelectCommand="SELECT * FROM [Enquiry]"></asp:SqlDataSource>
                </td>
            </tr>
        </table>
    
    </div>
    </form>
</body>
</html>
