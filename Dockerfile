FROM ubuntu:26.04

ENV DEBIAN_FRONTEND=noninteractive
COPY ucsf-chimerax_ubuntu26.04_amd64.deb /tmp/

RUN apt-get update && apt-get install -y --no-install-recommends \
      libxcb-cursor0 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 \
      libxcb-randr0 libxcb-render-util0 libxcb-shape0 libxcb-xkb1 \
      libxcb-xfixes0 libxkbcommon-x11-0 \
      libgl1 libegl1 libdbus-1-3 \
      libnss3 libxcomposite1 libxdamage1 libxrandr2 libasound2t64 \
      xvfb fonts-dejavu-core \
      build-essential \
      ca-certificates patch \
      /tmp/ucsf-chimerax_ubuntu26.04_amd64.deb \
 && rm -rf /var/lib/apt/lists/*
