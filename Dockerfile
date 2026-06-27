# Use the official OCaml/OPAM base image based on Debian 12
# This image supports multiple architectures, including linux/arm64 for Apple Silicon.
FROM ocaml/opam:debian-12-ocaml-4.14

# Set non-interactive mode for apt-get to avoid prompt warnings
ENV DEBIAN_FRONTEND=noninteractive

# Update and install system dependencies.
# The 'opam' user has passwordless sudo access in these images.
RUN sudo apt-get update && sudo apt-get install -y --no-install-recommends \
    z3 \
    build-essential \
    libgmp-dev \
    libmpfr-dev \
    libzmq3-dev \
    m4 \
    git \
    pkg-config \
    && sudo apt-get clean \
    && sudo rm -rf /var/lib/apt/lists/*

# Add the Verimag Synchronous tools repository to OPAM and update
RUN opam repo add verimag-sync-repo "http://www-verimag.imag.fr/DIST-TOOLS/SYNCHRONE/opam-repository" --all-switches \
    && opam update

# Install lustre-v6, kind2, and other Verimag synchronous tools (lutin, rdbg)
RUN opam install -y lustre-v6 kind2 lutin rdbg

# Set environment variables so that OPAM binaries are globally accessible
ENV PATH="/home/opam/.opam/4.14/bin:/home/opam/.opam/default/bin:${PATH}"

# Set the working directory
WORKDIR /workspace

# Set default shell to bash
SHELL ["/bin/bash", "-c"]

# Default command is to open an interactive bash shell
CMD ["/bin/bash"]
