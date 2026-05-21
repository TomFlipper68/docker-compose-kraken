
showinvoice = new ClickHandler({}); // Defined in eos.js

showinvoice.beforeClickSelect = function(data) {
    if( data === undefined || !data )  {
        throw 'Error. Click handler called out of context';
    }
    var faktnr = data.row.get('fakturanr');
    if(faktnr !== '0' && faktnr !== '' && faktnr !== null) {
        var s = data.row.get('region').indexOf(' ')
        var region = data.row.get('region').substring(0,s)
        if (region =='600') {
            window.open('http://admsql11/palettearena/ShowInvoice.aspx?invoiceseries=0' + region + '&invoiceno=' + faktnr);
        } else if (region =='200') {
            window.open('http://admsql11/palettearena/ShowInvoice.aspx?invoiceseries=0' + region + '&invoiceno=' + faktnr);
        } else {
            window.open('http://admsql11/palettearena/ShowInvoice.aspx?invoiceseries=' + region + '&invoiceno=' + faktnr);
        }
    }
    return false;
}
