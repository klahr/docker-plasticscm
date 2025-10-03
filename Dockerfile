# SPDX-License-Identifier: GPL-2.0-only

FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    TZ=Europe/Stockholm

RUN echo "tzdata tzdata/Areas select Europe" | debconf-set-selections && \
    echo "tzdata tzdata/Zones/Europe select Stockholm" | debconf-set-selections && \
    apt-get update && \
    apt-get install -y libgtk-3-0 xdg-utils wget gnupg2 apt-transport-https gosu colordiff vim \
        xterm desktop-file-utils && \
    wget -qO- https://www.plasticscm.com/plasticrepo/stable/ubuntu/Release.key | \
        gpg --dearmor -o /etc/apt/trusted.gpg.d/plasticscm.gpg && \
    echo "deb [signed-by=/etc/apt/trusted.gpg.d/plasticscm.gpg] https://www.plasticscm.com/plasticrepo/stable/ubuntu/ ./" > \
        /etc/apt/sources.list.d/plasticscm-stable.list && \
    apt-get update && \
    apt-get install -y plasticscm-client-gui && \
    update-desktop-database /usr/share/applications && \
    rm -rf /var/lib/apt/lists/*

COPY config/vimrc /home/ubuntu/.vimrc
COPY config/xdg-open-wrapper.sh /usr/local/bin/xdg-open-wrapper.sh
COPY exec-cm.sh /exec-cm.sh
COPY exec-gui.sh /exec-gui.sh

RUN mv /usr/bin/xdg-open /usr/bin/xdg-open.real && \
    chmod +x /usr/local/bin/xdg-open-wrapper.sh && \
    ln -s /usr/local/bin/xdg-open-wrapper.sh /usr/bin/xdg-open

WORKDIR /home/ubuntu/wkspaces
