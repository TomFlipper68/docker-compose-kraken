######################################################################################################
# Initiate
######################################################################################################

param(
    [string]$application,
    [string]$server_instance,
    [string]$database,
    [string]$branch_version,
	[bool]$run_quiet = $false,
	[bool]$run_debug = $false,
    [int]$debug_level = 0
)

$current_dir = (Get-Location)
$common_dir = "$current_dir\Common"
. "$common_dir\functions.ps1"
$source = Get_source -file_path $PSCommandPath
$source_friendly = Get_source_friendly -source $source


if ($debug_level -gt 1) {
	Write-Host "$source - Inparameter debug_level: $debug_level"
}

if ($debug_level -gt 1) {
	Write-Host "$source - Inparameter application: $application"
	Write-Host "$source - Inparameter server_instance: $server_instance"
	Write-Host "$source - Inparameter database: $database"
	Write-Host "$source - Inparameter branch_version: $branch_version"
}

$application_short = $application.ToLower() -replace "-", ""
$eoscore_template = "eoscore.ini.template"
$eoscore_outfile = "eoscore_${application_short}.ini"

$env_template = ".\.env.template"
$env_outfile = ".env"


######################################################################################################
# Create eoscore.ini from template
######################################################################################################

if ($debug_level -gt 1) {
	Write-Host "$source - Create eoscore.ini from template"
}

$content = Get-Content $eoscore_template -Raw
$content = $content.Replace("DB_NAME", $database)
$content = $content.Replace("DB_SERVER", $server_instance)
Set-Content -Path $eoscore_outfile -Value $content -NoNewline


######################################################################################################
# Create env file from template
######################################################################################################

if ($debug_level -gt 1) {
	Write-Host "$source - Create env file from template env file"
}

$content = Get-Content $env_template -Raw

if ($application_short -eq "hypergene") {
	$content = $content.Replace("param_image_label_hypergene", $branch_version)
}
elseif ($application_short -eq "bp1") {
	$content = $content.Replace("param_image_label_bp1", $branch_version)
}
elseif ($application_short -eq "bp2") {
	$content = $content.Replace("param_image_label_bp2", $branch_version)
}
elseif ($application_short -eq "wb2") {
	$content = $content.Replace("param_image_label_wb2", $branch_version)
}

Set-Content -Path $env_outfile -Value $content -NoNewline


######################################################################################################
# Start container
######################################################################################################

if ($debug_level -gt 0) {
	Write-Host "$source_friendly - Start container"
}

if ($run_quiet -and -not $run_debug) {
	docker compose -f docker-compose.yaml -f "docker-compose.$application_short.yaml" up -d
}
elseif (-not $run_quiet -and -not $run_debug) {
	docker compose -f docker-compose.yaml -f "docker-compose.$application_short.yaml" up
}
elseif ($run_quiet -and $run_debug) {
	docker compose -f docker-compose.yaml -f "docker-compose.$application_short.yaml" -f debug_core.yaml up -d
}
elseif (-not $run_quiet -and $run_debug) {
	docker compose -f docker-compose.yaml -f "docker-compose.$application_short.yaml" -f debug_core.yaml up
}


######################################################################################################