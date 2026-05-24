# Nextcloud Hello World App (NC31)

This is a simple "Hello World" application for Nextcloud 31.0.6 Enterprise, designed to verify the development, signing, and installation pipeline.

## Prerequisites

- **Nextcloud VM**: A running instance (e.g., via `limactl` named `nextcloud-dev`).
- **OpenSSL**: For generating signing keys.
- **Nextcloud `occ`**: Available inside the VM for app signing and enabling.

## Quick Start

### 1. Generate Signing Keys
The app must be signed to be installed on Enterprise instances. Generate your private key and certificate:
```bash
make keys
```
*Note: This creates `hello_world.key` and `hello_world.crt`. These are ignored by git and should be kept secure.*

### 2. Package and Deploy
Build the app tarball and copy it (along with keys and signing scripts) to the VM:
```bash
make deploy
```

### 3. Install and Sign in VM
Access your VM and run the installation steps:
```bash
limactl shell nextcloud-dev
```

Inside the VM shell:
```bash
# Extract to the apps directory
sudo tar -xjf ~/hello_world.tar.bz2 -C /var/www/html/apps/
sudo chown -R www-data:www-data /var/www/html/apps/hello_world

# Sign the app
sudo -u www-data php /var/www/html/occ integrity:sign-app \
  --privateKey=~/hello_world.key \
  --certificate=~/hello_world.crt \
  --path=/var/www/html/apps/hello_world

# Enable the app
sudo -u www-data php /var/www/html/occ app:enable hello_world
```

### 4. Verify
Open your browser and navigate to:
`http://localhost/index.php/apps/hello_world/`

## Development Structure
- `appinfo/`: Contains metadata (`info.xml`), routing (`routes.php`), and legacy boot logic (`app.php`).
- `lib/`: Modern AppFramework logic (Controller and Application classes).
- `templates/`: PHP/HTML views.
- `img/`: App icons and static assets.

## Troubleshooting
- **404 Errors**: Ensure `routes.php` is correct and clear the Nextcloud route cache if necessary.
- **Internal Server Error**: Check `/var/www/html/data/nextcloud.log`. Often caused by `._` files from macOS metadata (the Makefile uses `COPYFILE_DISABLE=1` to prevent this).
