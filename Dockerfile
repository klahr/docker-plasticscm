# SPDX-License-Identifier: GPL-2.0-only

FROM ubuntu:latest

RUN apt-get update && apt-get install -y wget gnupg2 apt-transport-https
RUN echo "deb https://www.plasticscm.com/plasticrepo/stable/ubuntu/ ./" | tee /etc/apt/sources.list.d/plasticscm-stable.list
RUN wget https://www.plasticscm.com/plasticrepo/stable/ubuntu/Release.key -O - | apt-key add -
RUN apt-get update
RUN apt-get install -y plasticscm-client-core colordiff vim

COPY vimrc /root/.vimrc
COPY exec-cm.sh /exec-cm.sh

WORKDIR /workspace

ENTRYPOINT ["/usr/bin/sh", "/exec-cm.sh"]
