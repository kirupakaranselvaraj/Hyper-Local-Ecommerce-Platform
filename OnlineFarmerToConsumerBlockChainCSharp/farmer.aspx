<%@ Page Language="C#" AutoEventWireup="true" CodeFile="farmer.aspx.cs" Inherits="farmer" MaintainScrollPositionOnPostback="true" %>

<%@ Register Src="Header.ascx" TagName="Header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Farmer Registration Page</title>
    
       <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script>
</head>
<body>
<center>
<uc1:Header ID="Header1" runat="server" />
    <form id="form1" runat="server">
    <DIV>
        <table border="1" cellpadding="4" cellspacing="0">
            <tr>
                <td colspan="6" style="height: 20px">
                    </td>
            </tr>
            <tr>
                <td style="width: 246px; height: 350px">
       
                
                </td>
                <td colspan="5" style="height: 350px;">
               <table border="1" cellpadding="5" cellspacing="0" id="TABLE1" onclick="return TABLE1_onclick()" class="table table-striped">
                                                                <tr>
                                                                    <td colspan="3" style="height: 21px" align="center">
                                                                        &nbsp;<asp:Label ID="Label8" runat="server" Font-Bold="True" Font-Size="16pt" Text="FARMER REGISTRATION"></asp:Label><br />
                                                                        <br />
                                                                        <asp:ValidationSummary ID="ValidationSummary1" cssClass="errormessagebackcolor" runat="server" ShowMessageBox="True" />
                                                                    </td>

                                                                </tr>
                   <tr>
                       <td style="width: 193px; height: 21px" align="left">
                           <asp:Label ID="Label10" runat="server"  Text="Farmer ID" Width="72px"></asp:Label>
                       </td>
                       <td style="width: 178px; height: 21px">
                           <asp:TextBox ID="TextBox1" runat="server"  Width="176px" Enabled="False"></asp:TextBox>
                       </td>
                       <td style="height: 21px; width: 32px;">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator8" runat="server" ControlToValidate="TextBox1"
                               ErrorMessage="ID Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
                   </tr>
                              
           
            <tr>
                <td style="width: 193px; height: 21px;" align="left"  >
                    <asp:Label ID="Label15" runat="server" Text="User Name"></asp:Label></td>
                <td style="width: 178px; height: 21px;"  >
                    <asp:TextBox ID="S1" runat="server" Width="176px" MaxLength="50"></asp:TextBox></td>
                <td style="height: 21px; width: 32px;"  >
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="S1" Style="z-index: 100; left: 672px;
                        position: absolute; top: 312px">*</asp:RequiredFieldValidator>
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator12" runat="server" ControlToValidate="S1"
                        ErrorMessage="Name Should Not be Empty" Style="position: relative">*</asp:RequiredFieldValidator></td>
            </tr>
             <tr>
                <td style="width: 193px; height: 21px;" align="left"  >
                    <asp:Label ID="Label1" runat="server" Text="Farmer Name" Width="112px"></asp:Label></td>
                <td style="width: 178px; height: 21px;"  >
                    <asp:TextBox ID="S2" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                <td style="height: 21px; width: 32px;"  >
                    &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator7" runat="server" ControlToValidate="s2">*</asp:RequiredFieldValidator></td>
            </tr>
            <tr>
                <td style="width: 193px; height: 26px;" align="left"  >
                    <asp:Label ID="Label16" runat="server" Text="Street"></asp:Label></td>
                <td style="width: 178px; height: 26px;"  >
                    <asp:TextBox ID="S3" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                <td style="height: 26px; width: 32px;"  >
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="s3">*</asp:RequiredFieldValidator></td>
            </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 26px" align="left">
                                                                      <asp:Label ID="Label2" runat="server" Text="Address"></asp:Label></td>
                                                                  <td style="width: 178px; height: 26px">
                                                                      <asp:TextBox ID="S5" runat="server" MaxLength="30" Width="176px" Height="104px" TextMode="MultiLine"></asp:TextBox></td>
                                                                  <td style="height: 26px; width: 32px;">
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" ControlToValidate="s5">*</asp:RequiredFieldValidator></td>
                                                              </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 26px" align="left">
                                                                      <asp:Label ID="Label18" runat="server" Text="City"></asp:Label></td>
                                                                  <td style="width: 178px; height: 26px">
                                                                      <asp:TextBox ID="S6" runat="server" MaxLength="30" Width="176px"></asp:TextBox></td>
                                                                  <td style="height: 26px; width: 32px;">
                    <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" ControlToValidate="s6">*</asp:RequiredFieldValidator></td>
                                                              </tr>
                                                              <tr>
                                                                  <td style="width: 193px; height: 21px" align="left">
                                                                      <asp:Label ID="Label3" runat="server" Text="Mobile"></asp:Label></td>
                                                                  <td align="left">
                                                                      <asp:TextBox ID="S8" runat="server" MaxLength="20" Width="176px"></asp:TextBox></td>
                                                                  <td style="height: 21px; width: 32px;">
                                                                      <asp:RequiredFieldValidator ID="RequiredFieldValidator9" runat="server" ControlToValidate="s8">*</asp:RequiredFieldValidator>
                                                                      <asp:RegularExpressionValidator ID="RegularExpressionValidator2" runat="server" ControlToValidate="S8"
                                                                          ErrorMessage="Mobile No. should be 10 digits" Style="position: relative" ValidationExpression="\d{10}">*</asp:RegularExpressionValidator></td>
                                                              </tr>
           
            <tr>
                <td style="width: 193px; height: 21px" align="left"  >
                    <asp:Label ID="Label9" runat="server" Text="E-Mail ID"></asp:Label></td>
                <td style="width: 178px; height: 21px"  >
                    <asp:TextBox ID="S9" runat="server" MaxLength="50" Width="176px"></asp:TextBox></td>
                <td style="height: 21px; width: 32px;"  >
                    &nbsp;<asp:RequiredFieldValidator ID="RequiredFieldValidator11" runat="server" ControlToValidate="s9">*</asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server" ControlToValidate="S9"
                        ErrorMessage="Invalid Mail ID" Style="position: relative" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*">*</asp:RegularExpressionValidator></td>
            </tr>
                        <tr>
                                        <td align="left" style="width: 206px; height: 23px">
                                            <asp:Label ID="Label11" runat="server" Text="Bank Name"></asp:Label></td>
                                        <td align="left" style="height: 23px">
                                            <asp:TextBox ID="TextBox5" runat="server" Width="299px"></asp:TextBox></td>
                                        <td style="height: 23px; width: 32px;">
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="TextBox5">*</asp:RequiredFieldValidator></td>
                                    </tr>
                                    <tr>
                                        <td align="left" style="width: 206px; height: 23px">
                                            <asp:Label ID="Label12" runat="server" Text="Branch Name"></asp:Label></td>
                                        <td align="left" style="height: 23px">
                                            <asp:TextBox ID="TextBox6" runat="server"></asp:TextBox></td>
                                        <td style="height: 23px; width: 32px;">
                                            <asp:RequiredFieldValidator ID="RequiredFieldValidator6" runat="server" ControlToValidate="TextBox6">*</asp:RequiredFieldValidator></td>
                                    </tr>
                   <tr>
                       <td align="left" style="width: 206px; height: 23px">
                           <asp:Label ID="Label4" runat="server" Text="Account No."></asp:Label></td>
                       <td align="left" style="height: 23px">
                           <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox></td>
                       <td style="height: 23px; width: 32px;">
                           <asp:RequiredFieldValidator ID="RequiredFieldValidator10" runat="server" ControlToValidate="TextBox2">*</asp:RequiredFieldValidator></td>
                   </tr>
                   <tr>
                       <td align="left" style="width: 206px; height: 23px">
                           <asp:Label ID="Label7" runat="server" Text="Photo"></asp:Label></td>
                       <td align="left" style="height: 23px">
                           <asp:FileUpload ID="FileUpload1" runat="server" /></td>
                       <td style="width: 32px; height: 23px">
                       </td>
                   </tr>
            <tr>
                <td style="width: 193px"  >
                    &nbsp;<asp:Button ID="Button3" runat="server" Text="Back" cssclass="btn btn-success" Font-Bold="True" Font-Italic="False" CausesValidation="False" /></td>
                <td style="width: 178px" align="center"  >
                    <asp:Button ID="Button1" runat="server" Text="Register" Font-Bold="True" Font-Italic="False" OnClick="Button1_Click" cssclass="btn btn-success" />
                    <asp:Label ID="Label6" runat="server" Text="Note: Password will be generated randomly"></asp:Label></td>
                <td style="width: 32px"  >
                    &nbsp;</td>
            </tr>
                                                                <tr>
                                                                    <td align="center" colspan="3">
                                                                        <asp:Label ID="lblTempId" runat="server" Font-Bold="True" Font-Size="14pt" ForeColor="White"
                                                                            Width="100%"></asp:Label>
                    <asp:Label ID="Label5" runat="server" ForeColor="Red" Width="100%"></asp:Label></td>
                                                                </tr>
        </table>
                </td>
            </tr>
        </table>
    </DIV>
    </form>
    </center>
</body>
</html>