<%@ Control Language="C#" AutoEventWireup="true" CodeFile="shopkeeperleftmenu.ascx.cs" Inherits="shopkeeperleftmenu" %>
<asp:Menu id="Menu1" runat="server" BackColor="#FCE8D7" DynamicHorizontalOffset="2" Font-Names="Verdana" Font-Size="0.9em" ForeColor="#990000" StaticSubMenuIndent="10px">
<StaticSelectedStyle BackColor="#FFCC66"></StaticSelectedStyle>

<StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></StaticMenuItemStyle>

<DynamicHoverStyle BackColor="#990000" ForeColor="White"></DynamicHoverStyle>

<DynamicMenuStyle BackColor="#FFFBD6"></DynamicMenuStyle>

<DynamicSelectedStyle BackColor="#FFCC66"></DynamicSelectedStyle>

<DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px"></DynamicMenuItemStyle>

<StaticHoverStyle BackColor="#990000" ForeColor="White"></StaticHoverStyle>
<Items>
      <asp:MenuItem NavigateUrl="ViewFarmers.aspx?approvetype=1" Text="Farmers List" Value="Customer"></asp:MenuItem>
       <asp:MenuItem NavigateUrl="ViewShopKeepers.aspx?approvetype=1" Text="Shop Keepers List" Value="Customer"></asp:MenuItem>
       <asp:MenuItem NavigateUrl="ViewCustomers.aspx?approvetype=1" Text="Customers List" Value="Customer"></asp:MenuItem>
    
<asp:MenuItem NavigateUrl="OrderByShopKeeper.aspx" Text="Raise Order To Farmer" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="ApproveOrdersToCustomer.aspx?type=1" Text="Approve Orders" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="DeliveryToCustomer.aspx?type=1" Text="Delivery" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="viewcultivate.aspx" Text="View Cultivations" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="viewharvest.aspx" Text="View Harvests" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="ApproveOrdersToCustomer.aspx?type=3" Text="View Orders" Value=""></asp:MenuItem>
<asp:MenuItem NavigateUrl="DeliveryToCustomer.aspx?type=3" Text="View Delivery" Value="View Delivery"></asp:MenuItem>
<asp:MenuItem NavigateUrl="~/changepassshopkeepers.aspx" Text="Change Password" Value="Change Password"></asp:MenuItem>

    <asp:MenuItem NavigateUrl="logout.aspx" Text="Logout" Value="Logout"></asp:MenuItem>
</Items>
</asp:Menu>