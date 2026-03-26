#!/bin/bash
# Run this on EACH WORKER NODE
# Replace the token and hash with values from your master's kubeadm init output

sudo modprobe br_netfilter
echo '1' | sudo tee /proc/sys/net/bridge/bridge-nf-call-iptables

sudo kubeadm join <MASTER-PRIVATE-IP>:6443 \
  --token <YOUR-TOKEN> \
  --discovery-token-ca-cert-hash sha256:<YOUR-HASH> \
  --ignore-preflight-errors=NumCPU,Mem
