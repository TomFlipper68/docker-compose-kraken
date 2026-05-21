using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using Microsoft.Reporting.WebForms;

public partial class SheetViewerMSRV : Eos.ExternalSheetViewer {
    protected void Page_Load(object sender, EventArgs e) {
        try {
            try {
                rptViewer.Visible = false;
                attachSessionAndLoadData();

                string reportName = Request.Params["reportName"];
                if( reportName == null || reportName == "" )
                    throw new Eos.EosWebError("query parameter reportName not given");

                string dataSourceName = Request.Params["dataSourceName"];
                if( dataSourceName == null || dataSourceName == "" )
                    throw new Eos.EosWebError("query parameter dataSourceName not given");

                RegisterForInvalidation();

                string msg = sheet.validateListeners();
                if( msg != null )
                    throw new Eos.EosWebInfoMessage(msg);

                rptViewer.LocalReport.ReportPath = this.AppSpecificPath + "sheetviewers/" + reportName;
                rptViewer.LocalReport.DataSources.Add(new ReportDataSource(dataSourceName, this.sheetTable));

                rptViewer.Visible = true;
            } catch( Eos.EosWebInfoMessage ex ) {
                SetInfoText(ex.Message);
            } catch( System.Exception ex ) {
                SetErrorText(ex.Message);
            }
        } finally {
            detachSession();
        }
    }

    private void RegisterForInvalidation() {
        litInvalidationJavaScript.Text = registerComponentForUpdates(String.Format("sheets[{0}]", this.sheet.sheetId));
    }

    private void SetInfoText(string txt) {
        txtMessage.Text = txt;
        txtMessage.Visible = true;
    }

    void SetErrorText(string txt) {
        txtError.Text = txt;
        txtError.Visible = true;
    }
}
