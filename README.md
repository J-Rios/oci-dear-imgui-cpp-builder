
# OCI-Dear-Imgui-CPP-Builder

An [OCI](https://opencontainers.org/) container image to generate an isolate environment that includes all the needed tools for building Dear Imgui C++ projects.

This container can be used from any OCI compatible container tool, such as **Docker**, **Podman**, etc.

## Usage

**Note:** All the scripts provided targets a Linux system to use.

The next files are provided to ease the usage of the container:

- **Makefile:** An UNIX Makefile to abstract and simplify the usage of the container technology.

- **Containerfile:** The OCI container definition file that can be used to build and create the image.

The **Makefile** offers the next commands:

```bash
make install - Download and install a published version of the container image from the remote registry.

make build - Local build the container image from the Containerfile (no needed if you have install it via make install).

make publish - Publish the local built container image to the remote registry.
```

By default the scripts will use *docker* as OCI tool to build/install the image. If you want to use a different tool, like *podman*, just set it via the "OCI" environment variable before running any command:

```bash
# A - Install the image via Docker
make install

# B - Build the image via Docker
make build

# C - Install the image via Podman
export OCI=podman
make install

# D - Build the image via Podman
export OCI=podman
make install
```

## Publishing a new container image version

Follow the next steps to publish a local built image to the remote registry:

1. Do your required modifications in the Containerfile.
2. Setup the image name, tag and remote registry to publish at *scripts/set_image_vars.sh*.
3. Create the new image version via `make build`.
4. Publish the image to the registry via `make publish`.

**Note:** you need to have access to the registry repository as owner or collaborator.
