<%@ Page Language="C#" AutoEventWireup="true" CodeFile="orderbyshopkeeper.aspx.cs" Inherits="orderbyshopkeeper" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc3" %>
<%@ Register Src="shopkeeperleftmenu.ascx" TagName="shopkeeperleftmenu" TagPrefix="uc4" %>
<%@ Register Src="customerleftmenu.ascx" TagName="customerleftmenu" TagPrefix="uc2" %>

<%@ Register Src="Header.ascx" TagName="Header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Add Orders</title>
     
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body>
    <form id="form1" runat="server">
    <DIV>
        <table border="1" cellpadding="4" cellspacing="0" width="100%">
            <tr>
                <td colspan="6" style="height: 20px">
                    <uc1:Header ID="Header1" runat="server" /></td>
            </tr>
            <tr>
                <td valign="top">
                    &nbsp;<uc4:shopkeeperleftmenu ID="Shopkeeperleftmenu1" runat="server" />
                </td>
                <td colspan="5" style="height: 350px;">
               <table border="1" cellpadding="5" cellspacing="0" id="TABLE1" onclick="return TABLE1_onclick()" width="600" class="table table-striped" >
                                                                <tr>
                                                                    <td colspan="3" style="height: 22px" align="left">
                                                                        &nbsp;<br />
                                                                        <br />
                                                                        <asp:Label ID="Label13" runat="server" Font-Bold="True" Font-Size="14pt" Style="position: relative"
                                                                            Text="ADD ORDER (TO FARMER)" Font-Italic="False"></asp:Label></td>

                                                                </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label10" runat="server"  Text="Select Farmer" Width="144px"></asp:Label>
                       </td>
                       <td style="width: 178px; height: 21px">
                           <asp:DropDownList cssclass="btn btn-primary" ID="D1" runat="server" AutoPostBack="True" Style="position: relative" Width="100px" OnSelectedIndexChanged="D1_SelectedIndexChanged">
                           </asp:DropDownList></td>
                       <td style="height: 21px; width: 20px;">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="D1"
                               InitialValue="Select" Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 21px;"  >
                    <asp:Label ID="Label15" runat="server" Text="Item Name" Width="144px"></asp:Label></td>
                <td style="width: 178px; height: 21px;"  >
                    <asp:DropDownList cssclass="btn btn-primary" ID="D2" runat="server" Style="position: relative" Width="100px" AutoPostBack="True" OnSelectedIndexChanged="D2_SelectedIndexChanged">
                    </asp:DropDownList>
                    <asp:HyperLink ID="HyperLink1" runat="server">[HyperLink1]</asp:HyperLink></td>
                <td style="height: 21px; width: 20px;"  >
                    &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="D2"
                        InitialValue="Select" Style="position: relative">*</asp:RequiredFieldValidator></td>
            </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label6" runat="server" Text="Sales Rate"
                               Width="144px" style="position: relative"></asp:Label></td>
                       <td style="width: 178px; height: 21px"><asp:DropDownList cssclass="btn btn-primary" ID="DropDownList2" runat="server" Width="100px" AutoPostBack="True" OnSelectedIndexChanged="DropDownList2_SelectedIndexChanged">
                       </asp:DropDownList></td>
                       <td style="width: 20px; height: 21px">
                           </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label2" runat="server" Style="position: relative" Text="Sales Rate (-Discount)"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList3" runat="server" Width="100px" AutoPostBack="True" OnSelectedIndexChanged="DropDownList3_SelectedIndexChanged">
                           </asp:DropDownList></td>
                       <td style="width: 20px; height: 21px">
                       </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label4" runat="server" Style="position: relative" Text="Quantity"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T4" runat="server" Style="position: relative" ValidationGroup="qty" AutoPostBack="True" OnTextChanged="T4_TextChanged"></asp:TextBox>
                           <asp:Button ID="Button3" runat="server" Text="Calculate (after Discount Applied)" Font-Bold="True" Font-Italic="False" ValidationGroup="qty" OnClick="Button3_Click" cssclass="btn btn-success" Visible="False"  /></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="T4"
                               Style="position: relative" ValidationGroup="qty">*</asp:RequiredFieldValidator>
                           </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 14px">
                           <asp:Label ID="Label11" runat="server" Style="position: relative" Text="Net Amount"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 14px">
                           <asp:TextBox ID="T9" runat="server" Style="position: relative" Enabled="False"></asp:TextBox></td>
                       <td style="width: 20px; height: 14px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="T9"
                               Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
            <tr>
                <td style="width: 193px"  >
                    &nbsp;</td>
                <td style="width: 178px" align="center"  >
                    <asp:Button ID="Button1" runat="server" Text="Add To Cart" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" />
                    </td>
                <td style="width: 20px"  >
                    &nbsp;</td>
            </tr>
                   <tr>
                       <td colspan="3">
                           <asp:Table ID="Table2" runat="server" Height="52px" Width="457px"  cssclass="table table-striped">
                           </asp:Table>
                           <asp:GridView ID="GridView1" runat="server" CellPadding="4" ForeColor="#333333" GridLines="None" DataKeyNames ="ItemName" OnRowDeleting="GridView1_RowDeleting"
                               Width="490px">
                               <RowStyle BackColor="#E3EAEB" />
                               <Columns>
                                   <asp:CommandField ShowDeleteButton="True" />
                               </Columns>
                               <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                               <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                               <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                               <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                               <EditRowStyle BackColor="#7C6F57" />
                               <AlternatingRowStyle BackColor="White" />
                           </asp:GridView><asp:Button ID="Button4" runat="server" Text="Paypal" Font-Bold="True" Font-Italic="False" OnClick="Button4_Click" />
                       </td>
                   </tr>
                                                                <tr>
                                                                    <td align="center" colspan="3">
                                                                        &nbsp;<asp:Label ID="Label5" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                                </tr>
        </table>
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" style="position: relative" />
                    <table style="width: 505px"  class="table table-striped">
                        <tr>
                            <td colspan="3">
                                <asp:Label ID="Label1" runat="server" Font-Bold="True" Font-Size="14pt" Style="position: relative"
                                    Text="CONFIRM ORDER AND MAKE PAYMENT"></asp:Label></td>
                        </tr>
                        <tr>
                            <td style="width: 228px">
                                <asp:Label ID="Label3" runat="server" Text="Credit Card Type" Width="144px"></asp:Label></td>
                            <td>
                                <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList1" runat="server" AutoPostBack="True" Style="position: relative" Width="155px" >
                                </asp:DropDownList></td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px">
                                <asp:Label ID="Label7" runat="server" Text="Credit Card No." Width="209px"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="txtCCNo" runat="server" Style="position: relative"></asp:TextBox></td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px; height: 32px">
                                <asp:Label ID="Label22" runat="server" Text="Valid From MM/yy" Width="209px"></asp:Label></td>
                            <td style="height: 32px">
                                <asp:TextBox ID="TextBox1" runat="server" MaxLength="5" Style="position: relative"></asp:TextBox>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="TextBox1"
                                    ErrorMessage="Invalid From Date" ValidationExpression="\d{2}/\d{2}" ValidationGroup="pay">*</asp:RegularExpressionValidator></td>
                            <td style="height: 32px">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px; height: 32px">
                                <asp:Label ID="Label23" runat="server" Text="Valid To MM/yy" Width="209px"></asp:Label></td>
                            <td style="height: 32px">
                                <asp:TextBox ID="TextBox2" runat="server" MaxLength="5" Style="position: relative"></asp:TextBox>
                                <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="TextBox2"
                                    ErrorMessage="Invalid To Date" ValidationExpression="\d{2}/\d{2}" ValidationGroup="pay">*</asp:RegularExpressionValidator></td>
                            <td style="height: 32px">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px; height: 32px">
                                <asp:Label ID="Label20" runat="server" Text="Bank Name [if Applicable]" Width="213px"></asp:Label></td>
                            <td style="height: 32px">
                                <asp:TextBox ID="txtBankName" runat="server" Style="position: relative"></asp:TextBox></td>
                            <td style="height: 32px">
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px">
                                <asp:Label ID="Label21" runat="server" Text="Bank Branch Name [if Applicable]" Width="215px"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="txtBranchName" runat="server" Style="position: relative"></asp:TextBox></td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 228px">
                                <asp:Label ID="Label12" runat="server" Text="Amount" Width="144px"></asp:Label></td>
                            <td>
                                <asp:TextBox ID="TextBox5" runat="server" Enabled="False" ></asp:TextBox></td>
                            <td>
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 17px; width: 228px;">
                                <asp:Label ID="Label16" runat="server" Text="Address to Sent" Width="144px"></asp:Label></td>
                            <td style="height: 17px">
                                <asp:TextBox ID="txtAddress" runat="server" Rows="5" TextMode="MultiLine"></asp:TextBox></td>
                            <td style="height: 17px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 17px; width: 228px;">
                                <asp:Label ID="Label8" runat="server" Text="Send to Account No." Width="144px"></asp:Label></td>
                            <td style="height: 17px">
                                <asp:Label ID="Label9" runat="server" Text="[Owner Acc No]" Width="144px"></asp:Label>
      </td>
                            <td style="height: 17px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 17px; width: 228px;">
                                <asp:Label ID="Label14" runat="server" Text="Account Bank Name" Width="144px"></asp:Label></td>
                            <td style="height: 17px">
                                <asp:Label ID="Label17" runat="server" Text="[Owner Acc No Bank Name]" Width="228px"></asp:Label></td>
                            <td style="height: 17px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 17px; width: 228px;">
                                <asp:Label ID="Label18" runat="server" Text="Account Branch Name" Width="144px"></asp:Label></td>
                            <td style="height: 17px">
                                <asp:Label ID="Label19" runat="server" Text="[Owner Acc No Bank Branch Name]" Width="207px"></asp:Label></td>
                            <td style="height: 17px">
                            </td>
                        </tr>
                        <tr>
                            <td style="height: 17px; width: 228px;">
                            </td>
                            <td style="height: 17px">
                                <asp:Button ID="Button2" runat="server" Text="Validate and Make Payment" Font-Bold="True" Font-Italic="False" CausesValidation="False" ValidationGroup="pay" OnClick="Button2_Click" cssclass="btn btn-success" /></td>
                            <td style="height: 17px">
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
        </table>
    </DIV>
    </form>
</body>
</html>