<%@ Page Language="C#" AutoEventWireup="false" CodeFile="vehicle.aspx.cs" Inherits="vehicle" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc4" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>



<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
       <link rel="stylesheet" href="css/bootstrap.min.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
     <title>Add Vehicle Details</title>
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
                <table class="table table-striped table-bordered" width="100%" border="0" >
                    <tr>
                        <td>
                            <uc1:header ID="Header1" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td align="left" style="height: 925px" valign="top">
                            <table width="100%" align="left">
                                <tr>
                                    <td  width="100%" >
                                        <table width="100%" align="left" class="table table-striped table-bordered">
                                            <tr>
                                                <td align="left" valign="top" style="width: 219px; height: 380px;">
                                                    <uc4:adminleftmenu ID="Adminleftmenu1" runat="server" />
                                                </td>
                                                <td style="height: 380px; width: 100%;" valign="top" align="center">
                                                    <div class="pageHead">
                                                        &nbsp;</div>
                                                    <div class="pad10pxLefRight aj">
                                                        &nbsp;<asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                                            SelectCommand="SELECT VehicleId From Vehicle"></asp:SqlDataSource>
                                                        <table border="1" cellpadding="5" cellspacing="0" width="50%" class="table table-striped table-bordered"  >
                                                              <tr>
                                                                  <td colspan="3" style="height: 21px" align="center">
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" ForeColor="Red" />
                                                                      <br />
                                                                      <asp:Label ID="Label26" runat="server" Font-Size="13pt" Text="VEHICLE DETAILS"></asp:Label></td>
                                                              </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 21px" align="left">
                                                                      <asp:Label ID="Label9" runat="server" Text="Vehicle ID"></asp:Label></td>
                                                                  <td style="width: 178px; height: 21px" align="left">
                                                                      <asp:TextBox ID="txtVehicleId" runat="server" MaxLength="50" Width="160px"></asp:TextBox></td>
                                                                  <td style="height: 21px" width="20">
                                                                      &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="txtVehicleId"
                                                                          ErrorMessage="Vehicle Id Should Not Be Empty" Font-Bold="True" Font-Size="12pt" ForeColor="Red">*</asp:RequiredFieldValidator>
                                                                      </td>
                                                              </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 20px;" align="left"  >
                    <asp:Label ID="Label1" runat="server" Text="Description"></asp:Label></td>
                <td style="width: 178px; height: 20px;" align="left"  >
                    <asp:TextBox ID="txtDesc" runat="server" Width="160px" MaxLength="30"></asp:TextBox></td>
                <td style="height: 20px" width="20"  >
                    </td>
            </tr>
                                                              <tr>
                                                                  <td align="left" style="width: 193px; height: 21px">
                                                                      <asp:Label ID="Label17" runat="server" Text="Model" Width="136px"></asp:Label></td>
                                                                  <td align="left" style="width: 178px; height: 21px">
                                                                      <asp:DropDownList cssclass="btn btn-primary" ID="DropDownList1" runat="server">
                                                                          <asp:ListItem>TATA</asp:ListItem>
                                                                          <asp:ListItem>Ashok Leyland</asp:ListItem>
                                                                      </asp:DropDownList></td>
                                                                  <td style="height: 21px" width="20">
                                                                      &nbsp;</td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    <asp:Label ID="Label3" runat="server" Text="Registration No." Width="136px"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                    <asp:TextBox ID="TextBox1" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 21px" width="20">
                                                                    </td>
                                                            </tr>
                                                            <tr>
                                                                <td align="left" style="width: 193px; height: 21px">
                                                                    <asp:Label ID="Label4" runat="server" Text="Remarks" Width="136px"></asp:Label></td>
                                                                <td align="left" style="width: 178px; height: 21px">
                                                                      <asp:TextBox ID="txtRemarks" runat="server" MaxLength="30" Width="160px"></asp:TextBox></td>
                                                                <td style="height: 21px" width="20">
                                                                    </td>
                                                            </tr>
            <tr>
                <td colspan="3"  >
                    <asp:Button ID="Button2" runat="server" Text="Add New" Font-Bold="True" Font-Italic="False" CausesValidation="False"  CssClass="btn btn-success" OnClick="Button2_Click1" />&nbsp;
                    <asp:Button ID="Button1" runat="server" Text="Submit" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click1" CssClass="btn btn-success" /></td>
            </tr>
                                                              <tr>
                                                                  <td align="left" colspan="3">
                    <asp:Label ID="lblErrorMessage" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                              </tr>
                                                            <tr>
                                                                <td align="left" colspan="3">
                                                                    <asp:Label ID="Label2" runat="server" Text="Select Vehicle Id" Width="188px"></asp:Label><asp:DropDownList
                                                                        ID="DropDownList2" runat="server" Width="280px" DataSourceID="SqlDataSource1" DataTextField="VehicleId" DataValueField="VehicleId">
                                                                    </asp:DropDownList><asp:Button ID="Button4" runat="server" CausesValidation="False"
                                                                        OnClick="Button4_Click"  Text="Delete" cssclass="btn btn-danger" /></td>
                                                            </tr>
        </table>
                                                           
                                                    </div>
                                                </td>
                                            </tr>
                                        </table>
                                        <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="<%$ ConnectionStrings:ConnectionString %>"
                                            SelectCommand="SELECT StaffCode From Staff"></asp:SqlDataSource>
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

