<%@ Control Language="C#" AutoEventWireup="true" CodeFile="customerleftmenu.ascx.cs" Inherits="customerleftmenu" %>
<asp:Menu id="Menu1" StaticSubMenuIndent="10px" ForeColor="#990000" Font-Size="0.9em" Font-Names="Verdana" DynamicHorizontalOffset="2" BackColor="#FCE8D7" runat="server">
<StaticSelectedStyle BackColor="#FFCC66"></StaticSelectedStyle>

<StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></StaticMenuItemStyle>

<DynamicHoverStyle BackColor="#990000" ForeColor="White"></DynamicHoverStyle>

<DynamicMenuStyle BackColor="#FFFBD6"></DynamicMenuStyle>

<DynamicSelectedStyle BackColor="#FFCC66"></DynamicSelectedStyle>

<DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></DynamicMenuItemStyle>

<StaticHoverStyle BackColor="#990000" ForeColor="White"></StaticHoverStyle>
<Items>
<asp:MenuItem NavigateUrl="orderbycustomer.aspx" Text="Order Entry" Value=""></asp:MenuItem>

<asp:MenuItem NavigateUrl="ViewDeliveryByCustomer.aspx?type=2" Text="View Delivery" Value="View Delivery"></asp:MenuItem>
<asp:MenuItem NavigateUrl="~/changepasscustomer.aspx" Text="Change Password" Value="Fuel Expense"></asp:MenuItem>
    <asp:MenuItem NavigateUrl="logout.aspx" Text="Logout" Value="Logout"></asp:MenuItem>
</Items>
</asp:Menu>