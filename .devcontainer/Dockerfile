# Reproducible OpenSCAD environment shared by every project created from this
# template.
#
# The base image is pinned by digest so a rebuild always uses the same OpenSCAD
# build. BOSL2 is not installed here; it comes from the git submodule in
# vendor/BOSL2 and is found through OPENSCADPATH (see devcontainer.json).
FROM openscad/openscad:trixie@sha256:ed6fed381a366bdd3c375ec63199254914b7f1bb8f208e10d910467a6a31266e

ARG USER_UID=1000
ARG USER_GID=1000

# git is needed for `git submodule update` on a fresh clone, make for the
# Makefile targets.
RUN apt-get update \
    && apt-get install -y --no-install-recommends git make ca-certificates \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid "${USER_GID}" dev \
    && useradd --uid "${USER_UID}" --gid "${USER_GID}" \
               --create-home --shell /bin/bash dev

USER dev
WORKDIR /workspaces
