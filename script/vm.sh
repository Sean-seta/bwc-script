#!/bin/bash

IMAGE_NAME="vm-with-cookie-thu"
ZONE="us-central1-a"

for i in $(seq 101 105); do
  INSTANCE_NAME="box-$i"
  echo "Creating VM: $INSTANCE_NAME"
  gcloud compute instances create "$INSTANCE_NAME" \
    --source-machine-image="$IMAGE_NAME" \
    --zone="$ZONE"
done
