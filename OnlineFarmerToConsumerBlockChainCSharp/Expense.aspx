<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Expense.aspx.cs" Inherits="Expense" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
     <title>Add Expense Details</title>
    <style>
    td .whitefont
    {
    color:white;
    font-weight:bold;
   background:#507c97;
    }
    
    </style>
     
   
    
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
                                    <td style="width: 78%; height: 518px;">
                                        <table width="100%" align="left">
                                            <tr>
                                                <td align="left" valign="top" style="width: 219px">
                                                    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
                                                </td>
                                                <td style="height: 25px; width: 100%;" valign="top" align="center">
                                                    <div class="pageHead">
                                                        &nbsp;</div>
                                                    <div class="pad10pxLefRight aj">
                                                        &nbsp;<table border="1" cellpadding="5" cellspacing="0" width="50%" class="table table-striped" >
                                                              <tr>
                                                                  <td colspan="3" style="height: 21px" align="center">
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" ForeColor="Red" />
                                                                      <br />
                                                                      <asp:Label ID="Label26" runat="server" Font-Size="13pt" Text="EXPENSE DETAILS"></asp:Label></td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    <asp:Label ID="Label3" runat="server" Text="Ref No."></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                    <asp:TextBox ID="txtRefNo" runat="server"></asp:TextBox></td>
                                                                <td style="height: 21px" width="20">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="txtRefNo"
                                                                        ErrorMessage="Ref No. Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    Vehicle Id</td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                    <asp:DropDownList cssclass="btn btn-primary" ID="ddlVehicleId" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlVehicleId_SelectedIndexChanged">
                                                                    </asp:DropDownList></td>
                                                                <td style="height: 21px" width="20">
                                                                </td>
                                                            </tr>
                                                            <tr>
        <td align="left" style="width: 180px; height: 34px">
            <asp:Label ID="Label1" runat="server" Text="Description"></asp:Label></td>
        <td align="left" style="width: 211px; height: 34px">
            <asp:Label ID="LblDescription" runat="server" Text="Label" Width="145px" Height="21px"></asp:Label></td>
    </tr>
    <tr>
        <td align="left" style="width: 180px; height: 34px">
            <asp:Label ID="Label2" runat="server" Text="Model"></asp:Label></td>
        <td align="left" style="width: 211px; height: 34px">
            <asp:Label ID="LblModel" runat="server" Text="Label" Width="143px"></asp:Label></td>
    </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 21px" align="left">
                                                                      <asp:Label ID="Label9" runat="server" Text="Entry date"></asp:Label></td>
                                                                  <td style="width: 178px; height: 21px" align="left">
                                                                      <asp:TextBox ID="txtEntryDate" runat="server"></asp:TextBox></td>
                                                                  <td style="height: 21px" width="20">
                                                                      &nbsp;
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtEntryDate"
                                                                          ErrorMessage="Entry Date Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" colspan="1">
                                                                    <asp:Label ID="Label4" runat="server" Text="Amount"></asp:Label></td>
                                                                <td align="left" colspan="3">
                                                                    <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox3"
                                                                        ErrorMessage="Amount Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" colspan="1">
                                                                    <asp:Label ID="Label6" runat="server" Text="Payment Mode"></asp:Label></td>
                                                                <td align="left" colspan="3">
                                                                    <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList3" runat="server">
                                                                        <asp:ListItem>Cash</asp:ListItem>
                                                                        <asp:ListItem>DD</asp:ListItem>
                                                                        <asp:ListItem>Cheque</asp:ListItem>
                                                                    </asp:DropDownList></td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" colspan="1" style="height: 30px">
                                                                    <asp:Label ID="Label7" runat="server" Text="Remarks"></asp:Label></td>
                                                                <td align="left" colspan="3" style="height: 30px">
                                                                    <asp:TextBox ID="TextBox4" runat="server"></asp:TextBox>
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="TextBox4"
                                                                        ErrorMessage="Remarks Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                                                            </tr>
            <tr>
                <td colspan="3"  >
                    <asp:Button ID="Button2" runat="server" Text="Add New" Font-Bold="True" Font-Italic="False" CausesValidation="False" OnClick="Button2_Click" cssclass="btn btn-success" />&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Submit" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" />
                    &nbsp;
                </td>
            </tr>
                                                            <tr>
                                                                <td colspan="3">
                                                                    <asp:Label ID="Label5" runat="server" Text="Select Ref. No" Width="188px"></asp:Label><asp:DropDownList
                                                                        ID="DropDownList2" runat="server" Width="280px">
                                                                    </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                                                                        OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
                                                            </tr>
                                                              <tr>
                                                                  <td align="left" colspan="3">
                    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                              </tr>
                                                              <tr>
                                                                  <td align="center" colspan="3">
                                                                      <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CellPadding="4"
                                                                          DataKeyNames="RefNo" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                                                                          Width="800px" AllowPaging="True" PageSize="5">
                                                                          <RowStyle BackColor="#E3EAEB" />
                                                                          <Columns>
                                                                              <asp:BoundField DataField="RefNo" HeaderText="RefNo" ReadOnly="True" SortExpression="RefNo" />
                                                                              <asp:BoundField DataField="VehicleId" HeaderText="VehicleId" SortExpression="VehicleId" />
                                                                              <asp:BoundField DataField="EntryDate" HeaderText="EntryDate" ReadOnly="True" SortExpression="EntryDate" />
                                                                              <asp:BoundField DataField="Amount" HeaderText="Amount" SortExpression="Amount" />
                                                                              <asp:BoundField DataField="PaymentMode" HeaderText="PaymentMode" SortExpression="PaymentMode" />
                                                                              <asp:BoundField DataField="Remarks" HeaderText="Remarks" SortExpression="Remarks" />
                                                                              <asp:BoundField DataField="ExpenseType" HeaderText="ExpenseType" SortExpression="ExpenseType" />
                                                                          </Columns>
                                                                          <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                                          <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                                          <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <EditRowStyle BackColor="#7C6F57" />
                                                                          <AlternatingRowStyle BackColor="White" />
                                                                      </asp:GridView>
                                                                      <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                                          SelectCommand="SELECT [RefNo], [VehicleId], Convert(Varchar(10),[EntryDate],103) As EntryDate, [Amount], [PaymentMode], [Remarks], [ExpenseType] FROM [Expense]">
                                                                      </asp:SqlDataSource>
                    </td>
                                                              </tr>
                                                                <tr>
                                                                    <td align="center" colspan="3">
                                                                        &nbsp;</td>
                                                                </tr>
        </table>
                                                           
                                                    </div>
                                                </td>
                                            </tr>
                                            <tr>
                                                <td align="left" style="width: 219px" valign="top">
                                                </td>
                                                <td align="center" style="width: 100%; height: 25px" valign="top">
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


