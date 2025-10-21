#!/bin/bash

usage() {
	echo "Usage: $0 <tex-file>"
	exit 1
}

# use docker or podman
DOCKER=$(command -v docker || command -v podman)

build_image() {
	echo "Building Docker image..."
	$DOCKER build -t $CONTAINER_NAME .
}

compile_tex() {
    $DOCKER run --rm \
        -v "$(pwd)":/workspace:z \
        -w /workspace \
        $CONTAINER_NAME \
        latexmk -pdfdvi -f -interaction=nonstopmode -jobname=main "$TEX_FILE"
    $DOCKER run --rm \
        -v "$(pwd)":/workspace:z \
        -w /workspace \
        $CONTAINER_NAME \
        latexmk -c
}

if [[ $# -ne 1 ]]; then
	usage
fi

TEX_FILE=$1
CONTAINER_NAME="tex-env"

if ! $DOCKER image inspect $CONTAINER_NAME >/dev/null 2>&1; then
	build_image
else
	echo "Using existing Docker image..."
fi

compile_tex
