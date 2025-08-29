#!/usr/bin/env bash

ssh-keygen -t ed25519 -C "zayn@vpc-peering-lab-github" -f ~/.ssh/zayn_ed25519

if [ $? -eq 0 ]; then
  chmod 400 ~/.ssh/zayn_ed25519
  echo "Key generated and permissions locked down"
else
  echo "Key generation failed"
  exit 1
fi