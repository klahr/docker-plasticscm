# SPDX-License-Identifier: GPL-2.0-only

FROM ubuntu:latest

RUN export DEBIAN_FRONTEND=noninteractive
RUN echo "tzdata tzdata/Areas select Europe" | debconf-set-selections
RUN echo "tzdata tzdata/Zones/Europe select Stockholm" | debconf-set-selections
RUN apt-get update
RUN apt-get install -y libgtk-3-0 xdg-utils wget gnupg2 apt-transport-https gosu colordiff vim
RUN echo "deb https://www.plasticscm.com/plasticrepo/stable/ubuntu/ ./" | tee /etc/apt/sources.list.d/plasticscm-stable.list
RUN wget https://www.plasticscm.com/plasticrepo/stable/ubuntu/Release.key -O - | apt-key add -
RUN apt-get update
RUN apt-get install -y plasticscm-client-gui

COPY config/vimrc /home/ubuntu/.vimrc
COPY exec-cm.sh /exec-cm.sh
COPY exec-gui.sh /exec-gui.sh

WORKDIR /workspace
