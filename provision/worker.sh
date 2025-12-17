#!/usr/bin/env bash
set -euo pipefail

if [ ! -f /etc/kubernetes/kubelet.conf ]; then
  if [ -f /vagrant/join-command.sh ]; then
    bash /vagrant/join-command.sh
  else
    echo "join-command.sh not found; run master provisioning first."
    exit 1
  fi
fi

