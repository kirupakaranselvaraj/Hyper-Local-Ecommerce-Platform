<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BrickItems.aspx.cs" Inherits="BrickItems" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc2" %>

<%@ Register Src="Header.ascx" TagName="Header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Add Brick Item</title>
     
       <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <DIV>
        <table border="0" cellpadding="4" cellspacing="0">
            <tr>
                <td colspan="6" style="height: 20px">
                    <uc1:Header ID="Header1" runat="server" /></td>
            </tr>
            <tr>
                <td valign="top">
                    <uc2:adminleftmenu id="Adminleftmenu1" runat="server">
                    </uc2:adminleftmenu></td>
                <td colspan="5" style="height: 350px;">
               <table border="1" cellpadding="5" cellspacing="0" id="TABLE1" onclick="return TABLE1_onclick()"  class="table table-striped">
                                                                <tr>
                                                                    <td colspan="3" style="height: 21px" align="center">
                                                                        &nbsp;<br />
                                                                        <br />
                                                                        <asp:Label ID="Label26" runat="server" Font-Size="13pt" Text="BRICK DETAILS"></asp:Label></td>

                                                                </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label10" runat="server"  Text="Brick Code" Width="144px"></asp:Label>
                       </td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="TextBox1" runat="server"  Width="150px"></asp:TextBox>
                       </td>
                       <td style="height: 21px" width="20">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="TextBox1"
                               ErrorMessage="Brick Code Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 21px;"  >
                    <asp:Label ID="Label15" runat="server" Text="Brick Name"></asp:Label></td>
                <td style="width: 178px; height: 21px;"  >
                    <asp:TextBox ID="TextBox2" runat="server" Width="150px" MaxLength="50"></asp:TextBox></td>
                <td style="height: 21px" width="20"  >
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="TextBox2" >*</asp:RequiredFieldValidator>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="TextBox2"
                        ErrorMessage="Brick Name Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
            </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label1" runat="server" Style="position: relative" Text="Brick Type"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:DropDownList cssclass="btn btn-primary" ID="D1" runat="server" Style="position: relative" Width="157px">
                           </asp:DropDownList></td>
                       <td style="height: 21px" width="20">
                       </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label2" runat="server" Style="position: relative" Text="Rate/Brick"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="TextBox3" runat="server" MaxLength="50" Width="150px"></asp:TextBox></td>
                       <td style="height: 21px" width="20">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox3"
                               ErrorMessage="Brick Rate Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
            <tr>
                <td style="width: 193px" align="center"  >
                    &nbsp;<asp:Button ID="Button3" runat="server" Text="Back" cssclass="btn btn-success" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button3_Click" /></td>
                <td style="width: 178px" align="center"  >
                    <asp:Button ID="Button1" runat="server" Text="Save" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" />
                    </td>
                <td width="20"  >
                    &nbsp;</td>
            </tr>
                                                                <tr>
                                                                    <td align="center" colspan="3">
                                                                        <asp:Label ID="lblTempId" runat="server" Font-Bold="True" Font-Size="14pt" ForeColor="White"
                                                                            Width="100%"></asp:Label>
                    <asp:Label ID="Label5" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                                </tr>
                   <tr>
                       <td align="center" colspan="3">
                           <asp:Label ID="Label3" runat="server" Text="Select Brick Code" Width="188px"></asp:Label><asp:DropDownList
                               ID="DropDownList2" runat="server" Width="280px">
                           </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                               OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
                   </tr>
        </table>
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" style="position: relative" />
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                        DataKeyNames="BrickCode" DataSourceID="SqlDataSource1" ForeColor="#333333"
                        GridLines="None" Width="3px">
                        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <Columns>
                            <asp:BoundField DataField="BrickCode" HeaderText="BrickCode" ReadOnly="True" SortExpression="BrickCode" />
                            <asp:BoundField DataField="BrickName" HeaderText="BrickName" SortExpression="BrickName" />
                            <asp:BoundField DataField="BrickTypeCode" HeaderText="BrickTypeCode" SortExpression="BrickTypeCode" />
                            <asp:BoundField DataField="BrickRate" HeaderText="BrickRate" SortExpression="BrickRate" />
                        </Columns>
                        <RowStyle BackColor="#E3EAEB" />
                        <EditRowStyle BackColor="#7C6F57" />
                        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        SelectCommand="SELECT * From Brick"></asp:SqlDataSource>
                </td>
            </tr>
        </table>
    </DIV>
    </form>
</body>
</html>