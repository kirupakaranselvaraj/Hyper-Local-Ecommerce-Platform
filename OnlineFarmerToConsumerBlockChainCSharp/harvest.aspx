<%@ Page Language="C#" AutoEventWireup="true" CodeFile="harvest.aspx.cs" Inherits="harvest" MaintainScrollPositionOnPostback="true" %>
<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc2" %>
<%@ Register Src="Header.ascx" TagName="Header" TagPrefix="uc1" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Farmer Harvest Page</title>
    
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body>
<center>
 <uc1:Header ID="Header1" runat="server" />
    <form id="form1" runat="server">
    <DIV>
        <table width="100%">
            <tr>
                <td align="left" valign="top">
                    <uc2:farmerleftmenu ID="Farmerleftmenu1" runat="server" />
                </td>
                <td>
               <table border="1" cellpadding="5" cellspacing="0" id="TABLE1" onclick="return TABLE1_onclick()" class="table table-striped">
                                                                <tr>
                                                                    <td colspan="3" style="height: 21px" align="center">
                                                                        &nbsp;<asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Size="16pt" Text="FARMER HARVEST (STOCK UPDATE)" CssClass="myheaderforform"></asp:Label><br />
                                                                        <br />
                                                                        &nbsp;</td>

                                                                </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label10" runat="server"  Text="Farmer ID" Width="72px"></asp:Label>
                       </td>
                       <td align="left">
                           <asp:TextBox ID="TextBox1" runat="server"  Width="176px" Enabled="False"></asp:TextBox>
                       </td>
                       <td style="height: 21px; width: 20px;">
                           </td>
                   </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 21px;"  >
                    <asp:Label ID="Label15" runat="server" Text="User Name"></asp:Label></td>
                <td align="left"  >
                    <asp:TextBox ID="S1" runat="server" Width="176px" MaxLength="50" Enabled="False"></asp:TextBox></td>
                <td style="height: 21px; width: 20px;"  >
                    &nbsp;</td>
            </tr>
             <tr>
                <td style="width: 193px; height: 21px;"  >
                    <asp:Label ID="Label1" runat="server" Text="Item Name" Width="112px"></asp:Label></td>
                <td align="left"  >
                    &nbsp;<asp:DropDownList ID="DropDownList2" runat="server" Width="436px">
                    </asp:DropDownList></td>
                <td style="height: 21px; width: 20px;"  >
                    &nbsp;</td>
            </tr>
            <tr>
                <td style="width: 193px; height: 75px;"  >
                    <asp:Label ID="Label16" runat="server" Text="Harvest Quantity Production Will be [Numeric]"></asp:Label></td>
                <td align="left" style="height: 75px"  >
                    <asp:TextBox ID="txtHarvestQty" runat="server" MaxLength="30" Width="176px" ValidationGroup="a"></asp:TextBox></td>
                <td style="height: 75px; width: 20px;"  >
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtHarvestQty" ErrorMessage="Qty must not be empty">*</asp:RequiredFieldValidator>
                    <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtHarvestQty"
                        ErrorMessage="Value should be 0 to 90" MaximumValue="90" MinimumValue="0" Type="Integer">*</asp:RangeValidator></td>
            </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label7" runat="server" Text="in UOM"></asp:Label></td>
                       <td align="left">
                           <asp:DropDownList ID="DropDownList1" runat="server" Width="184px">
                               <asp:ListItem>Quintol</asp:ListItem>
                               <asp:ListItem>Ton</asp:ListItem>
                               <asp:ListItem>Bags</asp:ListItem>
                           </asp:DropDownList></td>
                       <td style="width: 20px; height: 26px">
                       </td>
                   </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 26px">
                                                                      <asp:Label ID="Label2" runat="server" Text="Details"></asp:Label></td>
                                                                  <td style="width: 178px; height: 26px" align="left">
                                                                      <asp:TextBox ID="txtDetails" runat="server" MaxLength="200" Width="518px" Height="104px" TextMode="MultiLine"></asp:TextBox></td>
                                                                  <td style="height: 26px; width: 20px;">
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtDetails" ErrorMessage="Details must not be empty">*</asp:RequiredFieldValidator></td>
                                                              </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label3" runat="server" Text="Discount Available"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:Panel ID="Panel1" runat="server">
                               <asp:RadioButton ID="RadioButton1" runat="server" AutoPostBack="True" Checked="True"
                                   GroupName="d" OnCheckedChanged="RadioButton1_CheckedChanged" Text="Yes" />
                               <asp:RadioButton ID="RadioButton2" runat="server" AutoPostBack="True" GroupName="d"
                                   OnCheckedChanged="RadioButton2_CheckedChanged" Text="No" /></asp:Panel>
                       </td>
                       <td style="width: 20px; height: 26px">
                       </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label4" runat="server" Text="Discount %"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:TextBox ID="txtDiscountPercent" runat="server" MaxLength="30" Width="176px" ValidationGroup="a"></asp:TextBox></td>
                       <td style="width: 20px; height: 26px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtDiscountPercent"
                               ErrorMessage="Discount Percent must not be empty">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label6" runat="server" Text="Unit Price"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:TextBox ID="txtUnitPrice" runat="server" MaxLength="30" ValidationGroup="a"
                               Width="176px"></asp:TextBox>
                           <asp:Button ID="Button3" runat="server" Text="Calculate" cssclass="btn btn-success" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button3_Click" ValidationGroup="a" /></td>
                       <td style="width: 20px; height: 26px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtDetails"
                               ErrorMessage="Details must not be empty">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label9" runat="server" Text="Gross Total"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:TextBox ID="txtGrossTotal" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                       <td style="width: 20px; height: 26px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtGrossTotal"
                               ErrorMessage="Gross Total must not be empty">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label11" runat="server" Text="Discount Amount"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:TextBox ID="txtDiscountAmount" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                       <td style="width: 20px; height: 26px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="txtDiscountAmount"
                               ErrorMessage="Discount Amount must not be empty">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 26px">
                           <asp:Label ID="Label12" runat="server" Text="Net Amount"></asp:Label></td>
                       <td align="left" style="width: 178px; height: 26px">
                           <asp:TextBox ID="txtNetAmount" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                       <td style="width: 20px; height: 26px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="txtNetAmount"
                               ErrorMessage="Net Amount must not be empty">*</asp:RequiredFieldValidator></td>
                   </tr>
            <tr>
                <td style="width: 193px"  >
                    &nbsp;</td>
                <td style="width: 178px" align="center"  >
                    <asp:Button ID="Button1" runat="server" Text="Save" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" />
                    </td>
                <td style="width: 20px"  >
                    &nbsp;</td>
            </tr>
                                                                <tr>
                                                                    <td align="center" colspan="3">
                                                                        <asp:Label ID="lblTempId" runat="server" Font-Bold="True" Font-Size="14pt" ForeColor="Red"
                                                                            Width="100%"></asp:Label>
                    <asp:Label ID="Label5" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                                </tr>
        </table>
                    <asp:ValidationSummary ID="ValidationSummary1" runat="server" />
                </td>
            </tr>
            <tr>
                <td>
                </td>
                <td>
                </td>
            </tr>
            <tr>
                <td>
                </td>
                <td>
                </td>
            </tr>
        </table>
    </DIV>
    </form>
    </center>
</body>
</html>