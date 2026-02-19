#/bin/bash

source ./sonargraph.env
docker buildx build --tag sonargraph:0.06 \
    --build-arg HELLO_USER="${HELLO_USER}" \
    --build-arg HELLO_PASS="${HELLO_PASS}" \
    --load \
    --tag sonargraph:0.06 \
    -f sonargraph.dockerfile .
