# SPDX-License-Identifier: GPL-2.0-only

FROM ubuntu:latest

RUN export DEBIAN_FRONTEND=noninteractive
RUN echo "tzdata tzdata/Areas select Europe" | debconf-set-selections
RUN echo "tzdata tzdata/Zones/Europe select Stockholm" | debconf-set-selections
RUN apt-get update
RUN apt-get install -y libgtk-3-0 xdg-utils wget gnupg2 apt-transport-https gosu colordiff vim
RUN mkdir -p /etc/apt/keyrings
RUN wget -qO /etc/apt/keyrings/plasticscm.gpg https://www.plasticscm.com/plasticrepo/stable/ubuntu/Release.key && echo "deb [signed-by=/etc/apt/keyrings/plasticscm.gpg] https://www.plasticscm.com/plasticrepo/stable/ubuntu/ ./" > /etc/apt/sources.list.d/plasticscm-stable.list
RUN apt-get update
RUN apt-get install -y plasticscm-client-gui

COPY config/vimrc /home/ubuntu/.vimrc
COPY exec-cm.sh /exec-cm.sh
COPY exec-gui.sh /exec-gui.sh

WORKDIR /workspace
