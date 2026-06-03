<%@ Page Language="C#" AutoEventWireup="true"  CodeFile="bank.aspx.cs" Inherits="bank" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc3" %>


<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Bank Entry</title> 
       <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body leftmargin="0" topmargin="0" bgcolor="">
    <form id="form1" runat="server">
    <div>  
    <center>
    <table width="100%"  border="0">
   
    <tr>
   
    <td>
    
        <table align="center" width="100%">
            <tr>
                <td align="left" colspan="3" style="height: 24px">
                    <uc1:header ID="Header1" runat="server" />
                </td>
            </tr>
            <tr>
                <td align="left" colspan="1" valign="top" width="100">
                    <uc3:adminleftmenu ID="Adminleftmenu1" runat="server" />
                    &nbsp;
                </td>
                <td align="center" colspan="2" width="800">
                    &nbsp;<table style="width: 30%" class="table table-striped">
                        <tr>
                            <td colspan="1" rowspan="12" valign="middle">
                                <asp:Image ID="Image1" runat="server" Height="161px" ImageUrl="~/images/register1.jpg"
                                    Width="217px" /></td>
                            <td align="center" colspan="3">
                    <asp:Label ID="Label1" runat="server" Text="Bank Details" Font-Names="Arial" Font-Size="14pt" ForeColor="Purple" style="position: relative"></asp:Label></td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblapplicationno" runat="server" Font-Bold="True" Font-Names="Arial"
                                    Font-Size="10pt" ForeColor="Black" Text="Bank Code"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="t1" runat="server" ForeColor="Blue" Width="100px"></asp:TextBox></td>
                            <td style="width: 13px">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                    <asp:Label  ID="lblstandard" runat="server" Text="Bank Name" Font-Names="Arial" Font-Size="10pt" Font-Bold="True" ForeColor="Black"></asp:Label></td>
                            <td style="width: 142px">
                                <asp:TextBox ID="t2" runat="server" ForeColor="Blue" Rows="1" Width="200px"></asp:TextBox></td>
                            <td style="width: 13px">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="t2"
                        ErrorMessage="Name. Should Not Be Empty">*</asp:RequiredFieldValidator></td>
                        </tr>
                        <tr>
                            <td align="left">
                    <asp:Label ID="lblStudentName" runat="server" Text="Address" Font-Names="Arial" Font-Size="10pt" Font-Bold="True" ForeColor="Black" Width="102px"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="t3" runat="server" Rows="5"
                        Width="200px" ForeColor="Blue" TextMode="MultiLine"></asp:TextBox></td>
                            <td style="width: 13px">
                    </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblFatherName" runat="server" Text="City" Font-Names="Arial" Font-Size="10pt" Font-Bold="True" ForeColor="Black"></asp:Label></td>
                            <td style="width: 142px; height: 26px;">
                    <asp:TextBox ID="t4" runat="server" Width="200px" ForeColor="Blue"></asp:TextBox></td>
                            <td style="height: 26px; width: 13px;">
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="t4"
                                    ErrorMessage="City Should Not Be Empty">*</asp:RequiredFieldValidator></td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblAge" runat="server" Font-Bold="True" Font-Names="Arial" Font-Size="10pt"
                                    ForeColor="Black" Text="District"></asp:Label></td>
                            <td style="width: 142px; height: 26px;">
                                <asp:TextBox ID="t5" runat="server" Width="200px" ForeColor="Blue"></asp:TextBox></td>
                            <td style="height: 26px; width: 13px;">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                    <asp:Label ID="lblGender" runat="server" Text="State" Font-Names="Arial" Font-Size="10pt" Font-Bold="True" ForeColor="Black"></asp:Label></td>
                            <td style="width: 142px; height: 25px;"><asp:DropDownList cssclass="btn btn-primary" ID="d1" runat="server" Width="200px" ForeColor="Blue">
                                <asp:ListItem>Select</asp:ListItem>
                                <asp:ListItem>TamilNadu</asp:ListItem>
                                <asp:ListItem>Kerala</asp:ListItem>
                                <asp:ListItem>Karnataka</asp:ListItem>
                                <asp:ListItem>AndhraPradesh</asp:ListItem>
                            </asp:DropDownList>&nbsp;</td>
                            <td style="height: 25px; width: 13px;">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblPhoneNo" runat="server" Font-Bold="True" Font-Names="Arial" Font-Size="10pt"
                                    ForeColor="Black" Text="EMail Id"></asp:Label></td>
                            <td align="left" style="height: 23px">
                                <asp:TextBox ID="t6" runat="server" ForeColor="Blue"
                                    Width="200px"></asp:TextBox></td>
                            <td style="height: 23px; width: 13px;">
                            </td>
                        </tr>
                        <tr>
                            <td align="left">
                                <asp:Label ID="lblEMailId" runat="server" Font-Bold="True" Font-Names="Arial" Font-Size="10pt"
                                    ForeColor="Black" Text="Phone Number"></asp:Label></td>
                            <td align="left" style="height: 23px">
                                <asp:TextBox ID="t7" runat="server" ForeColor="Blue" Width="200px"></asp:TextBox></td>
                            <td style="width: 13px; height: 23px">
                            </td>
                        </tr>
                        <tr>
                            <td align="center">
                    <asp:Button ID="btnClear" runat="server" Text="Add New" 
                        CausesValidation="False" Font-Bold="True" OnClick="btnClear_Click" />
                            </td>
                            <td style="width: 142px" align="center">
                    <asp:Button ID="btnUpdate" runat="server" Text="Save"  Font-Bold="True" OnClick="btnUpdate_Click" /></td>
                            <td style="width: 13px">
                            </td>
                        </tr>
                        <tr>
                            <td colspan="3" style="height: 21px">
                                <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Blue" Text="-"></asp:Label></td>
                        </tr>
                        <tr>
                            <td colspan="3" style="height: 21px">
                                <asp:Label ID="lblUserErrorMessage" runat="server" ForeColor="Black" Text="-"></asp:Label></td>
                        </tr>
                        <tr>
                            <td colspan="4" rowspan="1" valign="middle">
                                <asp:Label ID="Label2" runat="server" Text="Select Bank Code" Width="188px"></asp:Label><asp:DropDownList
                                    ID="DropDownList1" runat="server" Width="280px">
                                </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                                    OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
                        </tr>
                    </table>
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                        DataKeyNames="BankCode" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                        Width="3px">
                        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <Columns>
                            <asp:BoundField DataField="BankCode" HeaderText="BankCode" ReadOnly="True" SortExpression="BankCode" />
                            <asp:BoundField DataField="BankName" HeaderText="BankName" SortExpression="BankName" />
                            <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                            <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
                            <asp:BoundField DataField="District" HeaderText="District" SortExpression="District" />
                            <asp:BoundField DataField="State" HeaderText="State" SortExpression="State" />
                            <asp:BoundField DataField="EMailId" HeaderText="EMailId" SortExpression="EMailId" />
                            <asp:BoundField DataField="PhoneNumber" HeaderText="PhoneNumber" SortExpression="PhoneNumber" />
                        </Columns>
                        <RowStyle BackColor="#E3EAEB" />
                        <EditRowStyle BackColor="#7C6F57" />
                        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        SelectCommand="SELECT * From Bank"></asp:SqlDataSource>
                </td>
            </tr>
           
        </table>
     
    
    
    
    </td>
    </tr>
    </table>
        </center>
    </div>

    </form>
</body>
</html>

