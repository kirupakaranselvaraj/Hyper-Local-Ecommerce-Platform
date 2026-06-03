<%@ Page Language="C#" AutoEventWireup="false" CodeFile="BrickType.aspx.cs" Inherits="BrickType" %>

<<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
       <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
     <title>Brick Details</title>
    
       
</head>
<body> <center>
    <form id="form1" runat="server">
       
            <div>
                <table width="100%" border="0" class="fullcontent">
                    <tr>
                        <td>
                            <uc1:header ID="Header1" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="height: 925px" valign="top">
                            <table width="100%" align="left">
                                <tr>
                                    <td style="width: 78%;">
                                        <table width="100%" align="left">
                                            <tr>
                                                <td align="left" valign="top" style="width: 219px">
                                                    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
                                                </td>
                                                <td style="height: 25px; width: 100%;" valign="top" align="center">
                                                    
                                                    
                                                        <table border="1" cellpadding="5" cellspacing="0" width="50%" class="table table-striped" >
                                                              <tr>
                                                                  <td colspan="3" style="height: 21px" align="center">
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" ForeColor="Red" />
                                                                      <br />
                                                                      <asp:Label ID="Label26" runat="server" Font-Size="13pt" Text="ITEM TYPE DETAILS"></asp:Label></td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    <asp:Label ID="Label3" runat="server" Text="Item Type ID"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                    <asp:TextBox ID="txtBrickCode" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 21px" width="20">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtBrickCode"
                                                                        ErrorMessage="Code Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                        ForeColor="Red" InitialValue="Select">*</asp:RequiredFieldValidator></td>
                                                            </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 21px" align="left">
                                                                      <asp:Label ID="Label9" runat="server" Text="Item Type Name"></asp:Label></td>
                                                                  <td style="width: 178px; height: 21px" align="left">
                                                                      <asp:TextBox ID="txtBrickTypeName" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                  <td style="height: 21px" width="20">
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtBrickTypeName"
                                                                          ErrorMessage="Name Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                          ForeColor="Red" InitialValue="Select">*</asp:RequiredFieldValidator></td>
                                                              </tr>
            <tr>
                <td colspan="3"  >
                    <asp:Button ID="Button2" runat="server" Text="Add New" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button2_Click" cssclass="btn btn-success" />
                    <asp:Button ID="Button1" runat="server" Text="Submit" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" /></td>
            </tr>
                                                            <tr>
                                                                <td colspan="3">
                                                                    <asp:Label ID="Label2" runat="server" Text="Select Item Type Id" Width="188px"></asp:Label><asp:DropDownList
                                                                        ID="DropDownList2" runat="server" Width="280px" DataSourceID="SqlDataSource2" DataTextField="BrickTypeCode" DataValueField="BrickTypeCode">
                                                                    </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                                                                        OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
                                                            </tr>
                                                              <tr>
                                                                  <td align="left" colspan="3" style="height: 28px">
                    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                              </tr>
                                                              <tr>
                                                                  <td align="center" colspan="3" style="height: 27px">
                                                                      <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None"
                                                                          Width="3px" AutoGenerateColumns="False" DataKeyNames="BrickTypeCode" DataSourceID="SqlDataSource1">
                                                                          <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <RowStyle BackColor="#E3EAEB" />
                                                                          <EditRowStyle BackColor="#7C6F57" />
                                                                          <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                                          <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                                          <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <AlternatingRowStyle BackColor="White" />
                                                                          <Columns>
                                                                              <asp:BoundField DataField="BrickTypeCode" HeaderText="BrickTypeCode" ReadOnly="True"
                                                                                  SortExpression="BrickTypeCode" />
                                                                              <asp:BoundField DataField="BrickTypeName" HeaderText="BrickTypeName" SortExpression="BrickTypeName" />
                                                                          </Columns>
                                                                      </asp:GridView>
                                                                      <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                                          SelectCommand="SELECT * From BrickType"></asp:SqlDataSource>
                                                                      <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                                          SelectCommand="SELECT BrickTypeCode From BrickType"></asp:SqlDataSource>
                    </td>
                                                              </tr>
                                                               
        </table>
                                                           
                                                  
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                </table>
            </div>
      
    </form>  </center>
</body>
</html>
