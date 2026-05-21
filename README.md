# How to run Hypergene locally with Docker Compose

This document describes how to run an instance of Hypergene locally using Docker Compose.

### Table of Contents

1. [Prerequisites](#prerequisites)
1. [Running Hypergene](#running-hypergene)
    1. [Running With local SQL server](#running-with-local-sql-server)
    1. [Running Taskserver](#running-taskserver)
1. [Develop Applications](#develop-applications)
1. [Installing Applications](#installing-applications)
1. [Debugging](#debugging)
    1. [Python Modules](#python-modules)
1. [Trooble Shooting](#trouble-shooting)
    1. [Logging](#logging)

## Prerequisites
In order to install Hypergene you need the following installed on your computer.

1. Docker
1. Docker Compose

If you run Windows installing Docker Desktop will install all requirements.

https://docs.docker.com/desktop/setup/install/windows-install/

Install and set Docker Desktop to autostart. All commands below assumes a running Docker Desktop.

## Running Hypergene

<strong>All commands must be run in the project root folder</strong>

Make a copy of **.env.sample** and rename it **.env**

Make copies of **eoscore.example.ini and eosweb.example.ini** and rename them **eoscore.ini and eosweb.ini**

Set the version of Hypergene you want to run by changing IMAGE_LABEL in the file .env

    IMAGE_LABEL=24.5.0

for nightly master build set

    IMAGE_LABEL=0.0.0

Set the connectionstring in the file eoscore.ini

    Database=DRIVER={ODBC Driver 17 for SQL Server};SERVER=hyp-srv015.Hypergene.local\SQL2019;DATABASE=<db-name>;UID=XXXXX;PWD=XXXXXX;APP=EOS Core Server;

Start Hypergene by running the following command in the project root-folder in PowerShell (Windows) or Bash (Linux).

    docker compose up -d

It takes a while for Core to start up but when all is running you can access the installation at https://localhost/

To stop Hypergene, run the following:

    docker compose down

### Running With Local SQL Server

This describes how to run Hypergene in Docker Desktop running the database locally.

Make sure that Hypergene is down

    docker compose down

Copy the database backupfile to /mssql_import

We need to start SQL Server and create the database before we can start Hypergene.

Start SQL Server

    docker compose -f docker-compose.yaml -f mssql.yaml up -d mssql

Restore the database from the backupfile you copied to /mssql_import.

    docker compose -f docker-compose.yaml -f mssql.yaml exec mssql /import/importdb /import/<backup-file> <db-name>

Change the connectionstring in eoscore.ini to point at the new database.

    Database=DRIVER={ODBC Driver 17 for SQL Server};SERVER=mssql;DATABASE=<db-name>;UID=sa;PWD=s3crEtpassword;

Start Hypergene

    docker compose -f docker-compose.yaml -f mssql.yaml up -d

To stop Hypergene and SQL Server

    docker compose -f docker-compose.yaml -f mssql.yaml down

### Running Taskserver

Taskserver requires a running Hypergene to start properly. Make sure you have started Hypergene as described above.

Start Taskserver in a running Hypergene installation

    docker compose -f docker-compose.yaml -f taskserver.yaml up -d

Or if you run SQL Server locally

    docker compose -f docker-compose.yaml -f mssql.yaml -f taskserver.yaml up -d

Stop the services with the same command but with down instead of up -d

    docker compose -f docker-compose.yaml -f mssql.yaml -f taskserver.yaml down

## Develop Applications

To use the setup for developing apps take the following steps:

Make a copy of docker-compose.override.example.yaml and rename it docker-compose.override.yaml

In docker-compose.override.yaml change the paths under volumes to where you have the app repo checked out and set the app identity.

Example:

change

    - /<path to app>/app/content/resources:/opt/app_resources/<app identity>

to if on linux

    - /home/fredrik/git/ano/app/content/resources:/opt/app_resources/ano

to if on windows

    - C:/git/ano/app/content/resources:/opt/app_resources/ano

If you need more apps just create new lines under each volume.

Start the environment with the following command:

    docker compose up -d

or if you have a local SQL Server:

    docker compose -f docker-compose.yaml -f docker-compose.override.yaml -f mssql.yaml up -d

Uncomment the line AppDeveloperMode=1 in eoscore.ini for a smooth app development experience.



## Installing Applications

Copy the folder containing the application to /app_import

Install the app. Set the path to app.zip and connectionstring.

    docker compose -f docker-compose.yaml run --rm appmanager update_app --application-path "/app_import/<path to>/app.zip" --connstr "DRIVER={ODBC Driver 17 for SQL Server};SERVER=mssql;DATABASE=<db-name>;UID=sa;PWD=s3crEtpassword;" --application-resources-path /app_resources

Restart Hypergene

    docker compose restart

## Debugging

### Python Modules

If you want to be able to set breakpoints and debug an application's python modules (*interpreter_modules*, *lib*, *save_handlers*) in VSCode you need to ensure that there is a `\.vscode\launch.json` file in the application repository (the repository containing the Python files you want to debug, not this hypergene-docker-compose repository).

Example of this file:
```json
{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Debug Core Python",
            "type": "debugpy",
            "request": "attach",
            "pathMappings": [
                {
                    "localRoot": "${workspaceFolder}/app/content/resources",
                    "remoteRoot":"/opt/app_resources/wp"
                }
            ],
            "connect": {
                "port": 3001,
                "host": "localhost"
            }
        }
    ]
}
```
Match the "remoteRoot" lines with the path you have in your `docker-compose.override.yaml`.

Start Hypergene by running the following command in the project root-folder in PowerShell (Windows) or Bash (Linux):

    docker compose -f docker-compose.yaml -f docker-compose.override.yaml -f debug_core.yaml up -d

When the solution is up and running, you need to switch to the application repository in VSCode and start the **Debug Core Python** configuration in the *Run and Debug* menu.

## Trouble Shooting

### Logging
In order to view the logs of the different local services the `docker compose logs` command can be
used. When doing this the full docker compose command that was used to start the application should
be used. i.e. if the startup command was something like `docker compose -f docker-compose.yaml -f mssql.yaml -f docker-compose.override.yaml up`
then the logs command should be like `docker compose -f docker-compose.yaml -f mssql.yaml -f docker-compose.override.yaml logs`
in the examples below it assumed the startup command was like `docker compose up -d`

In order to view all logs from all the hypergene service the following command can be used:

    docker compose logs

In order to view the logs for a specific service the name of the service is added to the command,
i.e. for the core logs:

    docker compose logs core

If you would like to follow the logs and see them update continuously the `-f` flag can be added to
the command, i.e. to follow the akleja logs:

    docker compose logs akleja -f

In order to exit the logs when you have started following the you should hit `ctrl+c`.
