
###############################################################################

SHELL = /bin/bash
SCRIPTS="./scripts"

OCI ?= docker
export OCI

.PHONY: all help setup build

###############################################################################

### Main Targets ###

# make help
help:
	@ echo ""
	@ echo "Usage:"
	@ echo "  make install - Install container environment"
	@ echo "  make build - Local build the container"
	@ echo "  make publish - Publish the image to the registry"
	@ echo ""

# make setup (Install container/docker image from remote registry)
install: scripts_exec_permission
	@ $(SCRIPTS)/image_install.sh

# make build (Local build container/docker image)
build: scripts_exec_permission
	@ $(SCRIPTS)/image_build.sh

# make publish (Publish local built image to the remote registry)
publish: scripts_exec_permission
	@ $(SCRIPTS)/image_publish.sh

###############################################################################

### Auxiliary Targets ###

# Adds execution permission to the scripts
scripts_exec_permission:
	@ chmod +x $(SCRIPTS)/*.sh

###############################################################################
