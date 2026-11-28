# restic-homelab

Custom [restic](https://restic.net) build for my homelab.

## Usage

Specify backup repository via `RESTIC_*` environment variables.
Create a directory `backup` with the following files:
- `include` - containing list of files to backup
- `exclude` - containing list of files to exclude from backup. Optional, useful if you using wildcards in the include file
- `pre-backup.sh` - shell script to execute before backup. Optional

Bind mount `backup` directory to `/backup`. And do not forget to mount data to backup.

### Example

```systemd
[Unit]
Description=EXAMPLE backup container

[Service]
Image=ghcr.io/kray74/restic-homelab:VERSION

# rest-server host and credentials
Environment=RESTIC_REPOSITORY=rest:http://rest-server.example.com/REPO
Environment=RESTIC_REST_USERNAME=USER
Secret=rest-password,type=env,target=RESTIC_REST_PASSWORD

# repository password
Secret=restic-repo-password,target=/run/secrets/repo-password
Environment=RESTIC_PASSWORD_FILE=/run/secrets/repo-password

ContainerName=EXAMPLE-backup
HostName=EXAMPLE

# Mount backup instructions
Volume=./backup/:/backup/:Z,ro

# Mount data to backup
Volume=EXAMPLE-data.volume:/data/:ro
```

