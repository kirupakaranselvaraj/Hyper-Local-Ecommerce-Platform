<%@ Control Language="C#" AutoEventWireup="true" CodeFile="farmerleftmenu.ascx.cs" Inherits="farmerleftmenu" %>
<asp:Menu id="Menu1" StaticSubMenuIndent="10px" ForeColor="#990000" Font-Size="0.9em" Font-Names="Verdana" DynamicHorizontalOffset="2" BackColor="#FCE8D7" runat="server">
<StaticSelectedStyle BackColor="#FFCC66"></StaticSelectedStyle>

<StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></StaticMenuItemStyle>

<DynamicHoverStyle BackColor="#990000" ForeColor="White"></DynamicHoverStyle>

<DynamicMenuStyle BackColor="#FFFBD6"></DynamicMenuStyle>

<DynamicSelectedStyle BackColor="#FFCC66"></DynamicSelectedStyle>

<DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></DynamicMenuItemStyle>

<StaticHoverStyle BackColor="#990000" ForeColor="White"></StaticHoverStyle>
<Items>
<asp:MenuItem NavigateUrl="cultivate.aspx" Text="New Cultivation Entry" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="harvest.aspx" Text="New Harvest Entry" Value=""></asp:MenuItem>

<asp:MenuItem NavigateUrl="ApproveOrdersToShopKeeper.aspx?type=1" Text="Approve Orders" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="DeliveryToShopKeeper.aspx?type=1" Text="Delivery" Value=""></asp:MenuItem>

<asp:MenuItem NavigateUrl="viewcultivate.aspx" Text="View Cultivations" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="viewharvest.aspx" Text="View Harvests" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="ApproveOrdersToShopKeeper.aspx?type=3" Text="View Orders" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="DeliveryToShopKeeper.aspx?type=3" Text="View Delivery" Value="View Delivery"></asp:MenuItem>

<asp:MenuItem NavigateUrl="~/changepassfarmer.aspx" Text="Change Password" Value="Change Password"></asp:MenuItem>

    <asp:MenuItem NavigateUrl="logout.aspx" Text="Logout" Value="Logout"></asp:MenuItem>
</Items>
</asp:Menu>