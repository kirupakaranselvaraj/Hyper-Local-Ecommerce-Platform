<%@ Page Language="C#" AutoEventWireup="true" CodeFile="changepassfarmer.aspx.cs" Inherits="changepassfarmer" %>

<%@ Register Src="farmerleftmenu.ascx" TagName="farmerleftmenu" TagPrefix="uc4" %>

<%@ Register Src="adminleftmenu.ascx" TagName="adminleftmenu" TagPrefix="uc2" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<%@ Register Src="footer.ascx" TagName="footer" TagPrefix="uc3" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
     
    <title>Change Farmer Password</title>
     <link rel="stylesheet" href="mystyle.css">
  
  <script language="javascript">
function TextBoxNewPasswordClient(sender, args) {

  /*var v = document.getElementById('<%=TextBox2.ClientID%>').value;
    if (v.length <3) {
        args.IsValid = false;  // field is empty
    }
    else {
        // do your other validation tests here...
    }*/
}  
  </script>
     
</head>
<body>  <center>
    <form id="form1" runat="server">
      
            <div>
                <table width="100%" border="0" class="fullcontent">
                    <tr>
                        <td>
                            <uc1:header ID="Header1" runat="server" />
                        </td>
                    </tr>
                    <tr>
                        <td align="left">
                            <table width="100%">
                                <tr>
                                    <td width="75%">
                                        <table width="100%">
                                            <tr>
                                                <td valign="top" style="height: 393px">
                                                    <uc4:farmerleftmenu ID="farmerleftmenu1" runat="server" />
                                                    &nbsp;</td>
                                                <td valign="top" width="100%" style="height: 393px">
                                                    <div class="pageHead">
                                                         
                                                           <h3> Change Password</h3>
                                                        <h3>
                                                            <asp:Image ID="Image1" runat="server" />&nbsp;</h3>
                                                      
                                                    </div>
                                                    <div class="pad10pxLefRight aj">
                                                        <p align="justify">
                                                            <table border="1" cellpadding="5" cellspacing="0" width="300">
                                                                <tr>
                                                                    <td  >
                                                                        Old Password</td>
                                                                    <td style="width: 13px"  >
                                                                        <asp:TextBox ID="TextBox1" runat="server" TextMode="Password"
                                                                            ></asp:TextBox>
                                                                    </td>
                                                                    <td width="20"  >
                                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Old Password Should Not Be Empty" ControlToValidate="TextBox1" ForeColor="White"
                                                                         >*</asp:RequiredFieldValidator>
                                                                    </td>
                                                                </tr>
                                                                 <tr>
                                                                    <td  >
                                                                        New
                                                                        Password</td>
                                                                    <td style="width: 13px"  >
                                                                    <asp:TextBox ID="TextBox2" runat="server" TextMode="Password"
                                                                            ></asp:TextBox>
                                                                    </td>
                                                                    <td width="20"  >
                                                                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox2"
                                                                            ErrorMessage="New Password Should Not Be Empty" ForeColor="White">*</asp:RequiredFieldValidator>
                                                                        <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToCompare="TextBox1"
                                                                            ControlToValidate="TextBox2" ErrorMessage="Same Password" Operator="NotEqual">*</asp:CompareValidator></td>
                                                                </tr>
                                                                <tr>
                                                                    <td   align="center">
                                                                        &nbsp;</td>
                                                                    <td style="width: 13px" align="center"  >
                                                                        <asp:Button ID="Button1" runat="server" Text="Change" Font-Bold="True" Font-Size="12px" OnClick="Button1_Click" cssclass="btn btn-success" />
                                                                    </td>
                                                                    <td width="20"  >
                                                                        <asp:CustomValidator ID="CustomValidator1" runat="server" ControlToValidate="TextBox2"
                                                                            ErrorMessage="Invalid New Password [Minimum 3 characters]" ClientValidationFunction="TextBoxNewPasswordClient" OnServerValidate="CustomValidator1_ServerValidate">*</asp:CustomValidator></td>
                                                                </tr>
                                                                <tr>
                                                                    <td align="center"   colspan="3">
                                                                        <asp:Label ID="Label1" runat="server" ForeColor="Red"></asp:Label>&nbsp;<br />
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" />
                                    </td>
                                                                </tr>
                                                            </table>
                                                            <asp:MultiView ID="MultiView1" runat="server">
                                                                <asp:View ID="View1" runat="server">
                                                                    <asp:LinkButton ID="LinkButton1" runat="server">LinkButton</asp:LinkButton>
                                                                    <asp:Button ID="Button2" runat="server" Text="Button" />
                                                                    <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox></asp:View>
                                                                <asp:View ID="View2" runat="server">
                                                                    <asp:FileUpload ID="FileUpload1" runat="server" /></asp:View>
                                                            </asp:MultiView>
                                                            &nbsp; &nbsp; &nbsp; &nbsp; &nbsp;&nbsp;<asp:Table ID="Table1" runat="server" BackColor="Red"
                                                                BorderColor="Blue" BorderStyle="Solid" BorderWidth="1px" CellSpacing="0">
                                                                <asp:TableRow runat="server" BackColor="Red">
                                                                    <asp:TableCell runat="server" BackColor="Red">Farmer ID</asp:TableCell>
                                                                </asp:TableRow>
                                                            </asp:Table>
                                                        </p>
                                                    </div>
                                                    <!-- Text Contents End -->
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                </tr>
                            </table>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="1">
                            <uc3:footer ID="Footer1" runat="server" />
                        </td>
                    </tr>
                </table>
            </div>
      
    </form>  </center>
</body>
</html>


