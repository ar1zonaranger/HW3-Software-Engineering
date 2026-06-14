#!/bin/bash

PROJECT_DIR="$(pwd)"

if command -v cygpath >/dev/null 2>&1; then
  PROJECT_DIR="$(cygpath -m "$PROJECT_DIR")"
fi

case "$1" in
  build_generator)
    docker build -t hw3-generator ./generator
    ;;

  run_generator)
    mkdir -p data
    MSYS_NO_PATHCONV=1 docker run --rm -v "$PROJECT_DIR/data:/data" hw3-generator
    ;;

  create_local_data)
    mkdir -p local_data
    MSYS_NO_PATHCONV=1 python generator/generate.py local_data
    ;;

  build_reporter)
    docker build -t hw3-reporter ./reporter
    ;;

  run_reporter)
    mkdir -p data
    MSYS_NO_PATHCONV=1 docker run --rm -v "$PROJECT_DIR/data:/data" hw3-reporter
    ;;

  structure)
    find .
    ;;

  clear_data)
    mkdir -p data
    rm -f data/*.csv data/*.html
    ;;

  inside_generator)
    MSYS_NO_PATHCONV=1 docker run --rm -v "$PROJECT_DIR/data:/data" hw3-generator sh -c "python generate.py && ls -la /data && cat /data/*"
    ;;

  inside_reporter)
    mkdir -p data
    MSYS_NO_PATHCONV=1 docker run --rm -v "$PROJECT_DIR/data:/data" hw3-reporter sh -c "node report.js && ls -la /data && cat /data/*"
    ;;

  *)
    echo "Usage: ./run.sh {build_generator|run_generator|create_local_data|build_reporter|run_reporter|structure|clear_data|inside_generator|inside_reporter}"
    ;;
esac
