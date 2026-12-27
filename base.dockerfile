# Shared by the Debian, Ubuntu, ROS and Rust images. FLAVOR is the base image name and
# DISTRO is its tag, e.g. FLAVOR=ros DISTRO=jazzy.
ARG FLAVOR="ubuntu"
ARG DISTRO="latest"
FROM ${FLAVOR}:${DISTRO}

ENV LANG=en_US.UTF-8 LANGUAGE=en_US:en LC_ALL=en_US.UTF-8

# Install python, system tools, and some python dependencies.
# ROS base images set ROS_DISTRO; it is unset elsewhere, which skips the ROS packages.
RUN export DEBIAN_FRONTEND=noninteractive && \
    apt update && apt upgrade -yq ${ROS_DISTRO:+-o Dpkg::Options::=--force-overwrite} && \
    apt install -yq \
        python3 \
        python3-pip \
        python3-venv \
        curl \
        git \
        sudo \
        bash-completion \
        locales \
        ${ROS_DISTRO:+ros-${ROS_DISTRO}-ros-base ros-dev-tools} && \
    apt autoclean

# Set up locales
RUN echo "en_US.UTF-8 UTF-8" > /etc/locale.gen && locale-gen

# Create a user named 'developer' and assign sudo rules to it
RUN adduser --disabled-password --gecos '' developer && \
    adduser developer sudo && \
    echo '%sudo ALL=(ALL) NOPASSWD:ALL' >> /etc/sudoers

# Set environment variables to seamlessly work with python
ENV PATH="${PATH}:/home/developer/.local/bin"

# Use the user 'developer' for the dev container
USER developer

# Rust only: add the formatter, the linter, and the sources rust-analyzer needs
RUN if command -v rustup >/dev/null; then rustup component add rustfmt clippy rust-src; fi
