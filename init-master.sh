#!/bin/bash

kubeadm init --pod-network-cidr=10.244.0.0/16 --apiserver-advertise-address=$(hostname -I | awk '{print $1}') --control-plane-endpoint=$(hostname -I | awk '{print $1}') --cri-socket=unix:///var/run/containerd/containerd.sock --upload-certs --skip-phases=addon/kube-proxy

mkdir -p $HOME/.kube
cp -i /etc/kubernetes/admin.conf $HOME/.kube/config
chown $(id -u):$(id -g) $HOME/.kube/config

# kubectl taint nodes --all node-role.kubernetes.io/control-plane-
