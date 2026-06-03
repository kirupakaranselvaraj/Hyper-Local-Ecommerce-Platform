<%@ Page Language="C#" AutoEventWireup="true" CodeFile="CustomerLogin.aspx.cs" Inherits="CustomerLogin" %>

<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>User Login Page</title>
     
      <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body>
<center>
    <form id="form1" runat="server">
    <div>
        <table style="width: 722px">
            <tr>
                <td>
                    <uc1:header ID="Header1" runat="server" />
                </td>
            </tr>
            <tr>
                <td align="center">
                    <br />
                    <br />
                    <table  class="table table-striped" width="50%">
                        <tr>
                            <td align="center" colspan="1" rowspan="7">
                                <asp:Image ID="Image1" runat="server" ImageUrl="~/images/key.jpeg" CssClass="img-circle" /></td>
                            <td colspan="3" align="center">
                                <asp:Label ID="Label5" runat="server" Font-Bold="True" Font-Size="14pt" Text="LOGIN"></asp:Label></td>
                        </tr>
                        <tr>
                            <td>
                                <asp:Label ID="Label1" runat="server" Text="User Name"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="TextBox1" runat="server" Width="150px" AutoPostBack="True" OnTextChanged="TextBox1_TextChanged"></asp:TextBox></td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 26px">
                                <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label></td>
                            <td style="height: 26px">
                                <asp:TextBox ID="TextBox2" runat="server" TextMode="Password" Width="150px"></asp:TextBox></td>
                            <td style="height: 26px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 26px">
                                <asp:Label ID="Label6" runat="server" Text="User Type"></asp:Label></td>
                            <td style="height: 26px">
                                <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList1" runat="server">
                                    <asp:ListItem>Admin</asp:ListItem>
                                    <asp:ListItem>Customer</asp:ListItem>
                                </asp:DropDownList></td>
                            <td style="height: 26px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2">
                                <asp:Panel ID="Panel1" runat="server" Visible="False">
                                    <table style="width: 313px">
                                        <tr>
                                            <td style="height: 26px">
                                                <asp:Label ID="Label3" runat="server" Text="Security Code"></asp:Label></td>
                                            <td style="height: 26px">
                                                <asp:TextBox ID="TextBox3" runat="server" TextMode="Password" Width="150px"></asp:TextBox></td>
                                            <td style="height: 26px">
                                            </td>
                                        </tr>
                                    </table>
                                </asp:Panel>
                            </td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td align="center" colspan="3">
                                <asp:Button ID="Button1" runat="server" Text="Login" Width="96px" Height="31px" cssclass="btn btn-success"  OnClick="Button1_Click" /></td>
                        </tr>
                        <tr>
                            <td align="left" colspan="3">
                                <asp:Label ID="Label4" runat="server" Text="-" Width="280px" ForeColor="Red"></asp:Label></td>
                        </tr>
                    </table>
                    <br />
                    <br />
                    <br />
                </td>
            </tr>
            <tr>
                <td>
                </td>
            </tr>
        </table>
    
    
    </div>
    </form>
    </center>
</body>
</html>