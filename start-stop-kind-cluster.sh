#!/usr/bin/env bash

echo "This script for stop and start kubernetes cluster"

cluster="lab"

while true
do
    echo "============ Kubernetes Management ==========="
    echo "1. Start Kubernetes Cluster."
    echo "2. Stop Kubernetes Cluster."
    echo "3. Check Docker Containers."
    echo "4. Exit."

    read -p "Select Options: " choice

    case "$choice" in
        1)
            docker start "${cluster}-control-plane"
            docker start "${cluster}-worker"
            docker start "${cluster}-worker2"
            echo "Kubernetes Cluster started"
            ;;
        2)
            docker stop "${cluster}-control-plane"
            docker stop "${cluster}-worker"
            docker stop "${cluster}-worker2"
            echo "Kubernetes Cluster Stopped"
            ;;
        3)
            docker ps -a
            ;;
        4)
            echo "Goodbye!"
            break
            ;;
        *)
            echo "Invalid options"
            ;;
    esac
done
