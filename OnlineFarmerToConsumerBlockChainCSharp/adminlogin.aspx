<%@ Page Language="C#" AutoEventWireup="true" CodeFile="adminlogin.aspx.cs" Inherits="adminlogin" %>

<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>
<html>
<head>
<title>Login</title>
     
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body leftmargin="0" topmargin="0" >
 <form id="form1" runat="server">
  <table width="100%" border="1" >
        <tr>
            <td colspan="1">
                <uc1:header ID="Header1" runat="server" />
            </td>
        </tr>
        <tr >
            <td align="center">
                <br />
                <br />
                <table class="table table-striped" width="50%">
                    <tr>
                        <td colspan="1" rowspan="6" style="text-align: center">
                            <asp:Image ID="Image1" runat="server" Height="161px" ImageUrl="~/images/key.jpeg" CssClass="img-circle"
                                Width="150" /></td>
                        <td colspan="2" style="text-align: center">
                            <br />
                     
                            <asp:Label ID="Label3" runat="server" Font-Bold="True" Font-Size="14pt" Text="LOGIN"></asp:Label></td>
                    </tr>
                    <tr>
                        <td style="width: 121px; height: 26px;" align="right">
                            <asp:Label ID="Label1" runat="server" Text="USER NAME"></asp:Label></td>
                        <td style="height: 26px">
                            <asp:TextBox ID="tb_userName" runat="server" Width="130px" Font-Bold="True"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td style="height: 15px; width: 121px;" align="right">
                            <asp:Label ID="Label2" runat="server" Text="PASSWORD"></asp:Label></td>
                        <td style="height: 15px">
                            <asp:TextBox ID="tb_passWord" runat="server" TextMode="Password" Width="130px" Font-Bold="True"></asp:TextBox></td>
                    </tr>
                    <tr>
                        <td align="right" style="width: 121px; height: 15px">
                            <asp:Label ID="Label4" runat="server" Text="USER TYPE"></asp:Label></td>
                        <td style="height: 15px">
                            <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList1" runat="server" OnSelectedIndexChanged="DropDownList1_SelectedIndexChanged" Width="130px">
                                <asp:ListItem>Admin</asp:ListItem>
                                <asp:ListItem>Farmer</asp:ListItem>
                                <asp:ListItem>ShopKeeper</asp:ListItem>
                                <asp:ListItem>Customer</asp:ListItem>
                            </asp:DropDownList></td>
                    </tr>
                    <tr>
                        <td colspan="2" style="height: 15px" align="center">
                            &nbsp;<asp:Button ID="btnLogin" cssclass="btn btn-success" runat="server" OnClick="btn_save_Click" Text="Login" Font-Bold="True" /></td>
                    </tr>
                    <tr>
                        <td style="height: 15px" colspan="2">
                            </td>
                    </tr>
                </table>
                <br />
                <br />
                <asp:Label ID="lbl_error" runat="server" Text="-" ForeColor="Red"></asp:Label><br />
                <br />
            </td>
        </tr>
        <tr>
            <td style="height: 44px">
            </td>
        </tr>
    </table>
</form>

</body>

</html>
