#!/bin/bash
set -e

echo "===== RunPod ComfyUI Startup ====="

# -------------------------
# HARD-CODED WORKFLOW
# -------------------------

WORKFLOW_URL="https://huggingface.co/throwaway8463/LoRAs/resolve/main/Workflow%20-%20A%20(1).json"
WORKFLOW_DIR="/workspace/ComfyUI/workflows"
WORKFLOW_PATH="$WORKFLOW_DIR/default_workflow.json"

mkdir -p "$WORKFLOW_DIR"

# -------------------------
# Download workflow (runtime)
# -------------------------

if [ ! -f "$WORKFLOW_PATH" ]; then
    echo "Downloading workflow..."
    wget -O "$WORKFLOW_PATH" "$WORKFLOW_URL"
else
    echo "Workflow already exists."
fi

# -------------------------
# Start Jupyter
# -------------------------

echo "Starting Jupyter Lab..."
jupyter lab \
    --ip=0.0.0.0 \
    --port=8888 \
    --allow-root \
    --NotebookApp.token='' \
    --NotebookApp.password='' \
    --no-browser &

# -------------------------
# Start ComfyUI
# -------------------------

echo "Starting ComfyUI..."
cd /workspace/ComfyUI
python3 main.py --listen 0.0.0.0 --port 8188
