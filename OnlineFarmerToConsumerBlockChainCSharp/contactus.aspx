<%@ Page Language="C#" AutoEventWireup="true" CodeFile="contactus.aspx.cs" Inherits="contactus" %>
<%@ Register Src="header.ascx" TagName="header" TagPrefix="uc1" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head id="Head1" runat="server">
    <title>Contact Us</title><link href="mystyle.css" rel="stylesheet" type="text/css" />
    <script src="https://maps.googleapis.com/maps/api/js?key=AIzaSyBM2aDJC3sgtjiT3hHlOhmYRj08mcW4g1k&libraries=places&callback=initialize"
            async defer></script>
    <script type="text/javascript">  
        var mapcode;  
        var diag;  
        function initialize() {  
            mapcode = new google.maps.Geocoder();  
            var lnt = new google.maps.LatLng(26.45, 82.85);  
            var diagChoice = {  
                zoom: 9,  
                center: lnt,  
                diagId: google.maps.MapTypeId.ROADMAP  
            }  
            
           

              var uluru = {lat: 26.45, lng: 82.85};
        var map = new google.maps.Map(document.getElementById('map_populate'), {
          zoom: 9,
          center: uluru
        });
       
        
            diag = new google.maps.Map(document.getElementById('map_populate'), diagChoice);  
           /*  var marker = new google.maps.Marker({
          position: lnt,
          map: diag
        });*/
           
        }  
        function getmap() {  
            var completeaddress = document.getElementById('txtAddress').value; 
           
            mapcode.geocode({ 'address': completeaddress }, function (results, status) {  
                if (status == google.maps.GeocoderStatus.OK) {  
                    diag.setCenter(results[0].geometry.location);  
                    var hint = new google.maps.Marker({  
                        map: diag,  
                        position: results[0].geometry.location  
                    });  
                     
                } else {  
                    alert('Location Not Tracked. ' + status);  
                }  
            });  
        }  
        
        
        
        google.maps.event.addDomListener(window, 'load', initialize);  
    </script>  
  
   <link rel="stylesheet" href="mystyle.css">
  <script type="text/javascript" src="jquery/3.1.1/jquery.min.js"></script>
  <script type="text/javascript" src="js/bootstrap.min.js"></script></head>
<body leftmargin="0" topmargin="0" bgcolor="" onload="initialize()">
    <form id="form1" runat="server">
    <div>  <uc1:header ID="Header1" runat="server" />
    <center>
    <table class="table table-striped"  width="100%" >
   
    <tr>
   
    <td style="height: 275px" valign="top">
    
        <table class="table table-striped"  align="center" width="100%">
            <tr>
                <td align="left" colspan="1" rowspan="3" valign="top" style="width:10%">
                    &nbsp;<table class="table table-striped"  style="width: 851px">
                        <tr>
                            <td valign="top">
                                &nbsp;</td>
                            <td>
                                BlockChain Food Supply Chain Management,<br />
                                TamilNadu,<br />
                                India.<br />
                                Find us in Google Map<br />
                                &nbsp;Enter Location<asp:TextBox ID="txtAddress" runat="server">Chennai</asp:TextBox>
                                <input id="Button1" onclick="getmap();" type="button" value="Find" />
                               
                            </td>
                            <td>
                            </td>
                        </tr>
                    </table>
                </td>
            </tr>
           
        </table>
      <div id="map_populate" style="width: 500px; height: 400px">
                                </div>
    
    
    
    </td>
    </tr>
    </table>
        </center>
    </div>

    </form>
</body>
</html>

