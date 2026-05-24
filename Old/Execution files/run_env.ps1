######################################################################################################
# Initiate
######################################################################################################

param(
    [string]$env,
    [string]$db_name,
    [string]$server,
    [int]$debug_level = 0
)

$current_dir = (Get-Location)
$common_dir = "$current_dir\Common"
. "$common_dir\functions.ps1"
$source = Get_source -file_path $PSCommandPath
$source_friendly = Get_source_friendly -source $source


if ($debug_level -gt 1) {
	Write-Host "$source - Inparameter full_output: $full_output"
	Write-Host "$source - Inparameter debug_level: $debug_level"
	Write-Host "$source - Inparameter server: $server"
}

$template = "eoscore.ini.template"
$outFile = "eoscore_${env}.ini"


######################################################################################################
# Create eoscore.ini from template
######################################################################################################

if ($debug_level -gt 1) {
	Write-Host "$source - Create eoscore.ini from template"
}

$content = Get-Content $template -Raw
$content = $content.Replace("DB_NAME", $db_name)
$content = $content.Replace("DB_SERVER", $server)
Set-Content -Path $outFile -Value $content -NoNewline


######################################################################################################
# Start container
######################################################################################################

if ($debug_level -gt 0) {
	Write-Host "$source_friendly - Start container"
}

docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" up