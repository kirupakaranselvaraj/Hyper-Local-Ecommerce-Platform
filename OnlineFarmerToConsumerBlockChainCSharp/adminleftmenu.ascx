<%@ Control Language="C#" AutoEventWireup="false" CodeFile="adminleftmenu.ascx.cs" Inherits="adminleftmenu" %>
<asp:Menu ID="Menu1" runat="server" BackColor="#FCE8D7" DynamicHorizontalOffset="2" Font-Names="Verdana" Font-Size="0.9em" ForeColor="#990000" StaticSubMenuIndent="10px">
    <StaticSelectedStyle BackColor="#FFCC66" />
    <StaticMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
    <DynamicHoverStyle BackColor="#990000" ForeColor="White" />
    <DynamicMenuStyle BackColor="#FFFBD6" />
    <DynamicSelectedStyle BackColor="#FFCC66" />
    <DynamicMenuItemStyle HorizontalPadding="5px" VerticalPadding="2px" />
    <StaticHoverStyle BackColor="#990000" ForeColor="White" />
    <Items>
        <asp:MenuItem NavigateUrl="ViewFarmers.aspx?approvetype=1" Text="Farmers List" Value="Customer"></asp:MenuItem>
       <asp:MenuItem NavigateUrl="ViewShopKeepers.aspx?approvetype=1" Text="Shop Keepers List" Value="Customer"></asp:MenuItem>
       <asp:MenuItem NavigateUrl="ViewCustomers.aspx?approvetype=1" Text="Customers List" Value="Customer"></asp:MenuItem>
       
        <asp:MenuItem NavigateUrl="ViewFarmers.aspx?approvetype=2" Text="Approve Farmers"></asp:MenuItem>
        <asp:MenuItem NavigateUrl="ViewShopKeepers.aspx?approvetype=2" Text="Approve Shop Keepers"></asp:MenuItem>
        <asp:MenuItem NavigateUrl="ViewCustomers.aspx?approvetype=2" Text="Approve Customers"></asp:MenuItem>
        
   
        
        <asp:MenuItem NavigateUrl="viewcultivate.aspx" Text="View Cultivations" Value=""></asp:MenuItem>
        <asp:MenuItem NavigateUrl="viewharvest.aspx" Text="View Harvests" Value=""></asp:MenuItem>
        
              <asp:MenuItem NavigateUrl="viewblockchains.aspx" Text="View BlockChains" Value=""></asp:MenuItem>
            <asp:MenuItem NavigateUrl="logout.aspx" Text="Logout" Value=""></asp:MenuItem>
             
    
    </Items>
</asp:Menu>
