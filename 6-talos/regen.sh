#!/bin/bash

set -euo pipefail

# read -rp "Enter talos version: " talos_version
# read -rp "Enter kubernetes version: " kubernetes_version

talos_version="v1.13.13"
kubernetes_version="v1.34.1"

# regen controlplane config
talosctl gen config talos-proxmox-cluster https://192.168.0.75:6443 \
  --with-secrets secrets.yaml \
  --talos-version "$talos_version" \
  --kubernetes-version "$kubernetes_version" \
  --config-patch @patches/common.yaml \
  --config-patch @patches/controlplane.yaml \
  --config-patch @patches/controlplane-network.yaml \
  --output-types controlplane \
  --force \
  -o controlplane.yaml

# regen worker config
talosctl gen config talos-proxmox-cluster https://192.168.0.75:6443 \
  --with-secrets secrets.yaml \
  --talos-version "$talos_version" \
  --kubernetes-version "$kubernetes_version" \
  --config-patch @patches/common.yaml \
  --output-types worker \
  --force \
  -o worker.yaml #--config-patch @patches/worker.yaml \

# regen talosconfig
talosctl gen config talos-proxmox-cluster https://192.168.0.75:6443 \
  --with-secrets secrets.yaml \
  --output-types talosconfig \
  --force \
  -o talosconfig
