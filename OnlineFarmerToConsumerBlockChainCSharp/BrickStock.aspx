<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BrickStock.aspx.cs" Inherits="BrickStock" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc2" %>

<%@ Register Src="Header.ascx" TagName="Header" TagPrefix="uc1" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Brick Stock</title>
     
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
               <table border="1" cellpadding="5" cellspacing="0" id="TABLE1" onclick="return TABLE1_onclick()" class="table table-striped" >
                                                                <tr>
                                                                    <td colspan="3" style="height: 22px" align="center">
                                                                        &nbsp;<br />
                                                                        <br />
                                                                        <asp:Label ID="Label13" runat="server" Font-Bold="True" Font-Size="14pt" Style="position: relative"
                                                                            Text="BRICK STOCK UPDATE"></asp:Label></td>

                                                                </tr>
               
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label10" runat="server"  Text="Select Brick Type" Width="144px"></asp:Label>
                       </td>
                       <td style="width: 178px; height: 21px">
                           <asp:DropDownList cssclass="btn btn-primary" ID="D1" runat="server" AutoPostBack="True" Style="position: relative" Width="100px" OnSelectedIndexChanged="D1_SelectedIndexChanged">
                           </asp:DropDownList></td>
                       <td style="height: 21px; width: 20px;">
                           </td>
                   </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 21px;"  >
                    <asp:Label ID="Label15" runat="server" Text="Brick Name" Width="144px"></asp:Label></td>
                <td style="width: 178px; height: 21px;"  >
                    <asp:DropDownList cssclass="btn btn-primary" ID="D2" runat="server" Style="position: relative" Width="100px" OnSelectedIndexChanged="D2_SelectedIndexChanged" AutoPostBack="True">
                    </asp:DropDownList></td>
                <td style="height: 21px; width: 20px;"  >
                    &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="D2"
                        InitialValue="Select" Style="position: relative">*</asp:RequiredFieldValidator></td>
            </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label1" runat="server" Text="Type" Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList2" runat="server" Width="100px">
                               <asp:ListItem>Add</asp:ListItem>
                               <asp:ListItem>Less</asp:ListItem>
                           </asp:DropDownList></td>
                       <td style="width: 20px; height: 21px">
                       </td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label4" runat="server" Style="position: relative" Text="Quantity"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T4" runat="server" Style="position: relative" AutoPostBack="True" OnTextChanged="T4_TextChanged"></asp:TextBox></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="T4"
                               Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label6" runat="server" Style="position: relative" Text="Unit Rate/Brick"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T5" runat="server" Style="position: relative"></asp:TextBox></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="T5"
                               Style="position: relative">*</asp:RequiredFieldValidator>
                           <asp:Button ID="Button2" runat="server" Text="Calculate" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button2_Click" cssclass="btn btn-success" Visible="False" /></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label7" runat="server" Style="position: relative" Text="Gross Amount"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T6" runat="server" Style="position: relative" Enabled="False"></asp:TextBox></td>
                       <td style="height: 21px; width: 20px;">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="T6"
                               Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label8" runat="server" Style="position: relative" Text="Tax Percent"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T7" runat="server" Style="position: relative"></asp:TextBox></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="T7"
                               Style="position: relative">*</asp:RequiredFieldValidator>
                           <asp:Button ID="Button3" runat="server" Text="Calculate" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button3_Click" cssclass="btn btn-success" Visible="False" /></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label9" runat="server" Style="position: relative" Text="Tax Amount"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T8" runat="server" Style="position: relative" Enabled="False"></asp:TextBox></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="T8"
                               Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td style="width: 193px; height: 21px">
                           <asp:Label ID="Label11" runat="server" Style="position: relative" Text="Net Amount"
                               Width="144px"></asp:Label></td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="T9" runat="server" Style="position: relative" Enabled="False"></asp:TextBox></td>
                       <td style="width: 20px; height: 21px">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="T9"
                               Style="position: relative">*</asp:RequiredFieldValidator>
                           </td>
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
                                                                        &nbsp;<asp:Label ID="Label5" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                                </tr>
        </table>
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" style="position: relative" />
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                        DataKeyNames="SNo" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                        Width="3px">
                        <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <Columns>
                            <asp:BoundField DataField="SNo" HeaderText="SNo" InsertVisible="False" ReadOnly="True"
                                SortExpression="SNo" />
                            <asp:BoundField DataField="BrickTypeCode" HeaderText="BrickTypeCode" SortExpression="BrickTypeCode" />
                            <asp:BoundField DataField="BrickCode" HeaderText="BrickCode" SortExpression="BrickCode" />
                            <asp:BoundField DataField="StockType" HeaderText="StockType" SortExpression="StockType" />
                            <asp:BoundField DataField="UOM" HeaderText="UOM" SortExpression="UOM" />
                            <asp:BoundField DataField="Quantity" HeaderText="Quantity" SortExpression="Quantity" />
                            <asp:BoundField DataField="Rate" HeaderText="Rate" SortExpression="Rate" />
                            <asp:BoundField DataField="GrossAmount" HeaderText="GrossAmount" SortExpression="GrossAmount" />
                            <asp:BoundField DataField="TaxPercent" HeaderText="TaxPercent" SortExpression="TaxPercent" />
                            <asp:BoundField DataField="TaxAmount" HeaderText="TaxAmount" SortExpression="TaxAmount" />
                            <asp:BoundField DataField="NetAmount" HeaderText="NetAmount" SortExpression="NetAmount" />
                            <asp:BoundField DataField="EntryDate" HeaderText="EntryDate" SortExpression="EntryDate" />
                        </Columns>
                        <RowStyle BackColor="#E3EAEB" />
                        <EditRowStyle BackColor="#7C6F57" />
                        <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                        <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                        <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                        <AlternatingRowStyle BackColor="White" />
                    </asp:GridView>
                    <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                        SelectCommand="SELECT * From BrickStock"></asp:SqlDataSource>
                </td>
            </tr>
        </table>
    </DIV>
    </form>
</body>
</html>