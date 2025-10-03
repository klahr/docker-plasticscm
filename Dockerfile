# SPDX-License-Identifier: GPL-2.0-only

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=Europe/Stockholm

RUN echo "tzdata tzdata/Areas select Europe" | debconf-set-selections && \
    echo "tzdata tzdata/Zones/Europe select Stockholm" | debconf-set-selections && \
    apt-get update && \
    apt-get install -y libgtk-3-0 xdg-utils wget gnupg2 apt-transport-https gosu colordiff vim && \
    wget -qO- https://www.plasticscm.com/plasticrepo/stable/ubuntu/Release.key | \
        gpg --dearmor -o /etc/apt/trusted.gpg.d/plasticscm.gpg && \
    echo "deb [signed-by=/etc/apt/trusted.gpg.d/plasticscm.gpg] https://www.plasticscm.com/plasticrepo/stable/ubuntu/ ./" > \
        /etc/apt/sources.list.d/plasticscm-stable.list && \
    apt-get update && \
    apt-get install -y plasticscm-client-gui && \
    rm -rf /var/lib/apt/lists/*

COPY config/vimrc /home/ubuntu/.vimrc
COPY exec-cm.sh /exec-cm.sh
COPY exec-gui.sh /exec-gui.sh

WORKDIR /home/ubuntu/wkspaces
