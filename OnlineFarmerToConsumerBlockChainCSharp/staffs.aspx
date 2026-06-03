<%@ Page Language="C#" AutoEventWireup="false" CodeFile="staffs.aspx.cs" Inherits="staffs" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
       <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
     <title>Add Staff Details</title>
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
                                    <td style="width: 78%;">
                                        <table width="100%" align="left">
                                            <tr>
                                                <td align="left" valign="top" style="width: 219px">
                                                    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
                                                </td>
                                                <td style="height: 25px; width: 100%;" valign="top" align="center">
                                                    <div class="pageHead">
                                                        &nbsp;</div>
                                                    <div class="pad10pxLefRight aj">
                                                        &nbsp;<table border="1" cellpadding="5" cellspacing="0" width="50%" >
                                                              <tr>
                                                                  <td colspan="3" style="height: 21px" align="center">
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" ForeColor="Red" />
                                                                      <br />
                                                                      <asp:Label ID="Label26" runat="server" Font-Size="13pt" Text="STAFF DETAILS"></asp:Label></td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    <asp:Label ID="Label3" runat="server" Text="Staff Code"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                    <asp:TextBox ID="txtStaffCode" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 21px" width="20">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="txtStaffCode"
                                                                        ErrorMessage="Code Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                        ForeColor="Red" InitialValue="Select">*</asp:RequiredFieldValidator></td>
                                                            </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 21px" align="left">
                                                                      <asp:Label ID="Label9" runat="server" Text="Staff Name"></asp:Label></td>
                                                                  <td style="width: 178px; height: 21px" align="left">
                                                                      <asp:TextBox ID="txtStaffName" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                  <td style="height: 21px" width="20">
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtStaffName"
                                                                          ErrorMessage="Name Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                          ForeColor="Red" InitialValue="Select">*</asp:RequiredFieldValidator></td>
                                                              </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 20px;" align="left"  >
                    <asp:Label ID="Label1" runat="server" Text="Address"></asp:Label></td>
                <td style="width: 178px; height: 20px;" align="left"  >
                    <asp:TextBox ID="txtAddress" runat="server" Width="160px" MaxLength="30" TextMode="MultiLine"></asp:TextBox></td>
                <td style="height: 20px" width="20"  >
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtAddress"
                        ErrorMessage="Address Should Not Be Empty" ForeColor="Red" Font-Bold="True" Font-Size="12pt">*</asp:RequiredFieldValidator></td>
            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 20px">
                                                                    <asp:Label ID="Label2" runat="server" Text="Gender"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 20px">
                                                                      <asp:DropDownList cssclass="btn btn-primary" ID="ddlGender" runat="server">
                                                                          <asp:ListItem>Male</asp:ListItem>
                                                                          <asp:ListItem>Female</asp:ListItem>
                                                                      </asp:DropDownList></td>
                                                                <td style="height: 20px" width="20">
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 20px">
                                                                    <asp:Label ID="Label4" runat="server" Text="Designation"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 20px">
                                                                    <asp:DropDownList cssclass="btn btn-primary" ID="ddlDesig" runat="server">
                                                                        <asp:ListItem>Purchase Manager</asp:ListItem>
                                                                        <asp:ListItem>Sales Manager</asp:ListItem>
                                                                        <asp:ListItem>Store Manager</asp:ListItem>
                                                                        <asp:ListItem>Clerk</asp:ListItem>
                                                                        <asp:ListItem>Supervisor</asp:ListItem>
                                                                        <asp:ListItem>General Staff</asp:ListItem>
                                                                    </asp:DropDownList></td>
                                                                <td style="height: 20px" width="20">
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 20px">
                                                                    <asp:Label ID="Label6" runat="server" Text="Department"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 20px">
                                                                    <asp:DropDownList cssclass="btn btn-primary" ID="ddlDept" runat="server">
                                                                        <asp:ListItem>Office</asp:ListItem>
                                                                        <asp:ListItem>Store</asp:ListItem>
                                                                        <asp:ListItem>Purchase</asp:ListItem>
                                                                        <asp:ListItem>Sales</asp:ListItem>
                                                                    </asp:DropDownList></td>
                                                                <td style="height: 20px" width="20">
                                                                </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 20px">
                                                                    <asp:Label ID="Label7" runat="server" Text="Salary/Month"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 20px">
                                                                    <asp:TextBox ID="txtSalary" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 20px" width="20">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtSalary"
                                                                        ErrorMessage="Salary Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                        ForeColor="Red">*</asp:RequiredFieldValidator></td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 20px">
                                                                    <asp:Label ID="Label10" runat="server" Text="Mobile Number"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 20px">
                                                                    <asp:TextBox ID="txtMobilenumber" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 20px" width="20">
                                                                    <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="txtMobilenumber"
                                                                        ErrorMessage="Password Should Not Be Empty" Font-Bold="True" Font-Size="12pt"
                                                                        ForeColor="Red">*</asp:RequiredFieldValidator></td>
                                                            </tr>
            <tr>
                <td colspan="3"  >
                    <asp:Button ID="Button2" runat="server" Text="Add New" Font-Bold="True" Font-Italic="False" CausesValidation="False" />&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Submit" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click1" /></td>
            </tr>
                                                            <tr>
                                                                <td colspan="3">
                                                                    <asp:Label ID="Label5" runat="server" Text="Select Staff Code" Width="188px"></asp:Label><asp:DropDownList
                                                                        ID="DropDownList2" runat="server" Width="280px" DataSourceID="SqlDataSource2" DataTextField="StaffCode" DataValueField="StaffCode">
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
                                                                          DataKeyNames="StaffCode" DataSourceID="SqlDataSource1" ForeColor="#333333" GridLines="None"
                                                                          Width="3px">
                                                                          <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <Columns>
                                                                              <asp:BoundField DataField="StaffCode" HeaderText="StaffCode" ReadOnly="True" SortExpression="StaffCode" />
                                                                              <asp:BoundField DataField="StaffName" HeaderText="StaffName" SortExpression="StaffName" />
                                                                              <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
                                                                              <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
                                                                              <asp:BoundField DataField="Designation" HeaderText="Designation" SortExpression="Designation" />
                                                                              <asp:BoundField DataField="Department" HeaderText="Department" SortExpression="Department" />
                                                                              <asp:BoundField DataField="Salary" HeaderText="Salary" SortExpression="Salary" />
                                                                              <asp:BoundField DataField="MobileNo" HeaderText="MobileNo" SortExpression="MobileNo" />
                                                                          </Columns>
                                                                          <RowStyle BackColor="#E3EAEB" />
                                                                          <EditRowStyle BackColor="#7C6F57" />
                                                                          <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                                                                          <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                                                                          <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                                                                          <AlternatingRowStyle BackColor="White" />
                                                                      </asp:GridView>
                                                                      <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                                          SelectCommand="SELECT * From Staff"></asp:SqlDataSource><asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                                          SelectCommand="SELECT StaffCode From Staff"></asp:SqlDataSource>
                    </td>
                                                              </tr>
                                                               
        </table>
                                                           
                                                    </div>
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

