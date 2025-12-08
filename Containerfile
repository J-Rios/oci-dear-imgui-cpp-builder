FROM ubuntu:24.04

###############################################################################

### Tools Configuration ###

# CMake Setup (https://github.com/Kitware/CMake)
ARG CMAKE_VERSION="4.2.0"
ARG CMAKE_PKG="cmake-${CMAKE_VERSION}-linux-x86_64.sh"
ARG CMAKE_REPO_URL="https://github.com/Kitware/CMake/releases/download"
ARG CMAKE_PKG_URL="${CMAKE_REPO_URL}/v${CMAKE_VERSION}/${CMAKE_PKG}"

###############################################################################

# Set Environment Variable for no user interaction with APT
ARG DEBIAN_FRONTEND=noninteractive

###############################################################################

# Install system packages
RUN apt-get update && \
    apt-get install --yes --no-install-recommends apt-utils && \
    apt-get install --yes --no-install-recommends \
        ca-certificates git wget zip \
        build-essential binutils ccache gdb mingw-w64 doxygen \
        cmake make pkg-config ninja-build \
        mesa-utils libgl1-mesa-dev libglu1-mesa-dev libgl1-mesa-dev \
        libglu1-mesa-dev mesa-common-dev libxkbcommon-dev libxrandr-dev \
        libxinerama-dev libxcursor-dev libxi-dev libunwind-dev \
        wayland-protocols libwayland-dev libdecor-0-dev \
        libglfw3 libsdl2-2.0-0 \
        && \
    apt-get autoremove --yes && \
    apt-get clean --yes && \
    rm -rf /var/lib/apt/lists/*

# Setup ccache
RUN /usr/sbin/update-ccache-symlinks
ENV PATH="/usr/lib/ccache:${PATH}"

# CMake Installation
RUN wget ${CMAKE_PKG_URL} -O /tmp/cmake.sh && \
    chmod +x /tmp/cmake.sh && \
    /tmp/cmake.sh --skip-license --prefix=/usr/local && \
    rm -f /tmp/cmake.sh

# Container working directory
WORKDIR /workspace

# Add and Setup Container Entry Point Script
COPY ./scripts/entrypoint.sh /opt/entrypoint.sh
RUN chmod +x /opt/entrypoint.sh
ENTRYPOINT ["/opt/entrypoint.sh"]

###############################################################################
