<?php

/**

     Example external sheetviewer for Hypergene 14-1
    =================================================

    Supplied querystring parameters (with example values):
        - sessionUri : eos://_00003dc01a3828562cefd2234d019d6cb02ea4854ae6@127.0.0.1:1480
        - sheetId : workspaces[16516.edit].sheets[Transaktioner]

    Changes from 13-1.x:
        Parameters ws, wsId and frameId no longer supplied and should not be needed.
    
*/

// Fetch sheet Qname which is needed for invalidation and resizing (among other things).
$sheetQname = $_GET["sheetId"];

?>
<html>
    <head>
        <script src="../../../scripts/jquery.js" type="text/javascript"></script>
        <script src="../../../scripts/HG/inv/InvObj.js" type="text/javascript"></script>
        <script type="text/javascript">
            /**
                The javascript code below is an example which triggers closing of loading box and the initial resizing events.
            */
            
            jQuery(function() {
                // Create an InvObj to close the loading box.
                new HG.inv.InvObj({
                    generation: 1,
                    domId: "",
                    qname: "<?=$sheetQname?>"
                });
                
                // Resize the width and height
                parent.hg2.PubSub.trigger("<?=$sheetQname?>:ui:resizeheight");
                parent.hg2.PubSub.trigger("<?=$sheetQname?>:ui:resizewidth");
            });
        </script>
    </head>
    <body>
        Hello!<br>
        <?php
        // Print the supplied querystring parameters.
        foreach($_GET as $k => $v) {
            echo $k." : ".$v."<br>\n";
        }
        ?>
    </body>
</html>
