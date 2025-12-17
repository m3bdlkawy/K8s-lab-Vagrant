#!/usr/bin/env bash
set -euo pipefail

POD_CIDR="192.168.0.0/16"

# Pick the host-only IP (192.168.56.x) instead of NAT 10.0.2.15
MASTER_IP=$(hostname -I | tr ' ' '\n' | grep '^192\.168\.56\.' | head -n1)

if [ -z "${MASTER_IP}" ]; then
  echo "Could not determine master IP on 192.168.56.0/24"
  exit 1
fi

if [ ! -f /etc/kubernetes/admin.conf ]; then
  kubeadm init \
    --apiserver-advertise-address="${MASTER_IP}" \
    --pod-network-cidr="${POD_CIDR}" \
    --kubernetes-version=stable-1

  mkdir -p $HOME/.kube
  cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
  chown $(id -u):$(id -g) $HOME/.kube/config

  # Calico CNI
  kubectl apply -f https://raw.githubusercontent.com/projectcalico/calico/v3.28.0/manifests/calico.yaml

  # Save join command for workers
  kubeadm token create --print-join-command > /vagrant/join-command.sh
  chmod +x /vagrant/join-command.sh
fi

