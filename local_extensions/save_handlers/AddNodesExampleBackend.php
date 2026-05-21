<?php
/**
 * Not an ExtraObject but a backend handler for extraobject AddNodes. These are implemented as SaveHandler:s in PHP
 *
 */
class AddNodesExampleBackend implements ISaveHandler {
    function onSave(EosWorkspace $ws, $extraObjectId, $dataForSave, $extraInfo) {
        global $eos;

        require_once("class.EosSQL.php");
        require_once("class.EosWorkspace.php");

        if( EosUtils::evalBool($eos->getstate('readonly', '0')) )
            throw new EosException(t_("The report is write protected."));
           
        // Get connection for calling AddNodes object 
        $eo = new EosG2ExtraObject($extraObjectId, $ws);
        // Current user id
        $userid = $eos->userid;

        // Example of getting workflow processid using workspace object
        // $processid = $ws->getProcessId();
        
        // Build XML-argument from $dataForSave
        $xmlArg = '<nodes>';
        foreach( $dataForSave as $node ) {
            $xmlArg .= '<node id="'.str_replace('$', '', $node).'"/>';
        }
        $xmlArg .= '</nodes>';

        // Get stored procedure to use
        $sp = $eo->getSetting('sp');
        if( $sp == '' )
            throw new EosException(t_("No stored procedure supplied"));

        $sqlStr = ''.$sp.' '."'".$xmlArg."',".$userid;

        try {
            $sql = new EosMSSQL();
            $sql->utf8Errors = false;
            $sql->throwErrors = true;
            $sql->connect();
            $sql->execute($sqlStr);
        } catch( Exception $ex ) {
            throw new EosException($ex->getMessage());
        }
                
        $eo->invalidate();
    }
}

?>