<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SheetViewerMSRV.aspx.cs" Inherits="SheetViewerMSRV" %>
<%@ Register Assembly="Microsoft.ReportViewer.WebForms, Version=8.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a" Namespace="Microsoft.Reporting.WebForms" TagPrefix="rsweb" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml" >
<head runat="server">
    <title></title>
    <style type="text/css">
        .viewprereq {
          padding-top: 10px;
          padding-bottom: 10px;
          padding-left: 40px;
          text-align: left;
          font-size: 14px;
          font-weight: bold;
          color: #898989;
        }    
    </style>
    <script language="javascript" type="text/javascript"> 
    function pageLoad() {
        if( typeof(top.vw_frame_resize) == 'function' ) {
            top.vw_frame_resize("sframe<%=this.queryParam("frameid")%>", document);
        }
            
        if( typeof(top.checkVFrameSizes) == 'function' ) {
            top.checkVFrameSizes(); 
        }
        
        if( typeof(top.setPos) == 'function' ) {
            top.setPos(this, 'main');
        }
    }
    
    function pageUnload() {
        if( typeof(top.storePos) == 'function' ) {
            top.storePos(this, 'main');    
        }
    }
    </script>
</head>
<body onload="pageLoad()" onunload="pageUnload()" style="margin:0px;padding:0px">
    <asp:Literal ID="litInvalidationJavaScript" runat="server"></asp:Literal>
    <form id="frmMain" runat="server">
        <div style="height:600px">
            <asp:Label ID="txtError" runat="server" Text="" Visible="false" ForeColor="Red" CssClass="viewprereq"></asp:Label>
            <asp:Label ID="txtMessage" runat="server" Text="" Visible="false" CssClass="viewprereq"></asp:Label>
            <rsweb:ReportViewer ID="rptViewer" runat="server" style="" Width="100%" Height="100%" ExportContentDisposition="AlwaysAttachment" BackColor="#F6F5F1">
            </rsweb:ReportViewer>
        </div>
    </form>
</body>
</html>
