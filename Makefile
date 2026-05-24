APP_NAME=hello_world
VERSION=0.0.1
CERT=hello_world.crt
KEY=hello_world.key
TARBALL=$(APP_NAME).tar.bz2
VM_NAME=nextcloud-dev
VM_DEST=~
NC_APPS_PATH=/var/www/html/custom_apps

.PHONY: all clean package keys deploy

all: package

# Create the tarball for the app (disabling Mac metadata files)
package: clean
	@echo "Packaging $(APP_NAME)..."
	COPYFILE_DISABLE=1 tar -cjf $(TARBALL) $(APP_NAME)
	@echo "Created $(TARBALL)"

# Clean up build artifacts
clean:
	rm -f $(TARBALL)

# Generate fresh signing keys
keys:
	@echo "Generating signing keys..."
	openssl req -new -x509 -days 3650 -nodes \
		-out $(CERT) \
		-keyout $(KEY) \
		-subj "/C=US/ST=State/L=City/O=Organization/OU=Unit/CN=$(APP_NAME)"

# Deploy to the VM
deploy: package
	@echo "Deploying to $(VM_NAME)..."
	limactl copy $(TARBALL) $(KEY) $(CERT) sign.sh $(VM_NAME):$(VM_DEST)
	@echo "Files copied to $(VM_NAME). Now run sign.sh in the VM."

# Local help
help:
	@echo "Available targets:"
	@echo "  package  - Create the $(TARBALL) file"
	@echo "  clean    - Remove $(TARBALL)"
	@echo "  keys     - Generate $(KEY) and $(CERT)"
	@echo "  deploy   - Package and SCP everything to the VM ($(VM_HOST))"
