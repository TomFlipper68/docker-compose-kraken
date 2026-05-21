######################################################################################################
# Initiate
######################################################################################################

param(
    [string]$env,
    [string]$db_name,
    [int]$debug_level = 0
)

$current_dir = (Get-Location)
$source = Get_source -file_path $PSCommandPath
$source_friendly = Get_source_friendly -source $source


if ($debug_level -gt 1) {
	Write-Host "$source - Inparameter full_output: $full_output"
	Write-Host "$source - Inparameter debug_level: $debug_level"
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
Set-Content -Path $outFile -Value $content -NoNewline


######################################################################################################
# Create eoscore.ini from template
######################################################################################################

docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" up