######################################################################################################
# Common functions
######################################################################################################

function Get_source {
	param (
		[string]$file_path,
		[int]$debug_level = 0
	)

    $function = $MyInvocation.MyCommand.Name

	if ($debug_level -gt 2) {
		Write-Host "Functions.ps1 - $function - File_path: $file_path"
		Write-Host "Functions.ps1 - $function - Debug level: $debug_level"
	}

	$name = Split-Path -Leaf $file_path
	return $name.Substring(0,1).ToUpper() + $name.Substring(1)
}

function Get_source_friendly {
	param (
		[string]$source_in,
		[int]$debug_level = 0
	)

    $function = $MyInvocation.MyCommand.Name

    if ($debug_level -gt 2) {
		Write-Host "Functions.ps1 - $function - Source: $source_in"
		Write-Host "Functions.ps1 - $function - Debug level: $debug_level"
	}

	return ($source_in -replace "\.ps1$","") -replace "_"," "
}
