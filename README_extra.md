### Taskserver and Debug Python modules

# Kommandofil

C:\Users\thomas.moller\OneDrive - Hypergene AB\Dokument\WindowsPowerShell\Microsoft.PowerShell_profile.ps1

Not: efter ändringar i filen skriver man: . $PROFILE (som då laddas om)

# Kommandon:

Note: "environment" must be one of the values in: bp1, bp2, wb2

up-help
    Outputs the available commands

up "environment"
    docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" up

up-debug "environment"
    docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" -f debug_core.yaml up

up-silent "environment"
    docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" up -d

up-debug-silent "environment"
    docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" -f debug_core.yaml up -d

down
    docker compose -f docker-compose.yaml -f "docker-compose.$env.yaml" down

Example: up-debug-silent bp2


# No extras

docker compose -f docker-compose.yaml -f docker-compose.override.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml up -d


docker compose -f docker-compose.yaml -f docker-compose.override.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml up

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml up


# With task server
docker compose -f docker-compose.yaml -f docker-compose.override.yaml  -f taskserver.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml  -f taskserver.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml  -f taskserver.yaml up

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml  -f taskserver.yaml up


docker compose -f docker-compose.yaml -f docker-compose.override.yaml  -f taskserver.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml  -f taskserver.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml  -f taskserver.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml  -f taskserver.yaml up -d



# With debug and task server

docker compose -f docker-compose.yaml -f docker-compose.override.yaml  -f taskserver.yaml -f debug_core.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml  -f taskserver.yaml -f debug_core.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml  -f taskserver.yaml -f debug_core.yaml up -d

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml  -f taskserver.yaml -f debug_core.yaml up -d


docker compose -f docker-compose.yaml -f docker-compose.override.yaml  -f taskserver.yaml -f debug_core.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp1.yaml  -f taskserver.yaml -f debug_core.yaml up

docker compose -f docker-compose.yaml -f docker-compose.bp2.yaml  -f taskserver.yaml -f debug_core.yaml up

docker compose -f docker-compose.yaml -f docker-compose.wb2.yaml  -f taskserver.yaml -f debug_core.yaml up



# Db Uppgradering
docker pull harbor.dev-k8s.hypergene.se/hypergene/dbupdater:0.0.0-latestpush.master

docker run --rm harbor.dev-k8s.hypergene.se/hypergene/dbupdater:0.0.0-latestpush.master system update --connstr "Driver={ODBC Driver 17 for SQL Server};PORT=1433;SERVER=HYP-SRV015.Hypergene.local\SQL2019;DATABASE=development_test_template_bp_2;UID=eos_service;PWD=y3#S7qjsT8)q3k;APP=Docker;" --from_ver 27-02 --force

# Set command-dir:
cd_commands
    cd C:\Users\thomas.moller\"OneDrive - Hypergene AB"\Dokument\"Dokument Hypergene"\Teknik\Repos_not_in_Github\Commands
cd_docker
    cd C:\repos\hypergene-docker-compose\hypergene-docker-compose\

cd_hypergene
    cd C:\repos\hypergene\hypergene\

cd_bp2
    cd C:\repos\BP-1\hk_finplan\

cd_bp2
    cd C:\repos\HK-Finplan\hk_finplan\


# Kommando:
.\run_command.ps1 -debug_level 2