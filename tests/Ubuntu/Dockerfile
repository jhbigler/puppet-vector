FROM jrei/systemd-ubuntu:22.04

RUN apt update -y && apt-get -y install curl wget

RUN curl -fsSL --proto '=https' --proto-redir '=https' \
  https://install.datadoghq.com/vector/setup.sh \
  -o vector-setup.sh && bash vector-setup.sh
RUN wget https://apt.puppet.com/puppet7-release-focal.deb && \
    dpkg -i puppet7-release-focal.deb
RUN apt-get update && apt-get install -y puppet-agent
RUN /opt/puppetlabs/bin/puppet module install puppetlabs-stdlib --version 9.0.0
RUN /opt/puppetlabs/bin/puppet module install puppet-systemd
COPY test_manifest.sh /usr/local/sbin
RUN chmod +x /usr/local/sbin/test_manifest.sh
