#!/bin/bash

# Load environment variables from .env file
if [ -f .env ]; then
    export $(cat .env | grep -v '^#' | xargs)
fi

# Create generated directory
mkdir -p generated
mkdir -p generated/datasources

# Set defaults if not in .env
export PROMETHEUS_PORT=${PROMETHEUS_PORT:-9090}
export NODE_EXPORTER_PORT=${NODE_EXPORTER_PORT:-9100}
export CADVISOR_PORT=${CADVISOR_PORT:-8080}

# Generate prometheus.yml with envsubst
envsubst < prometheus/prometheus.yml > generated/prometheus.yml

# Generate grafana datasources with envsubst
envsubst < grafana/datasources/prometheus.yml > generated/datasources/prometheus.yml

# Copy other grafana files that don't need env substitution
cp -r grafana/dashboards generated/

echo "Configuration files generated with environment variables"
echo "Prometheus URL: http://prometheus:${PROMETHEUS_PORT}"
echo "Grafana Datasource URL: http://prometheus:${PROMETHEUS_PORT}"