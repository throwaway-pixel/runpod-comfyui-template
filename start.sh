#!/bin/bash
set -e

echo "===== RunPod ComfyUI Startup ====="

# -------------------------
# HARD-CODED ASSETS
# -------------------------

CHECKPOINT_URL="https://huggingface.co/throwaway8463/LoRAs/resolve/main/checkpoint.safetensors"
CHECKPOINT_DIR="/workspace/ComfyUI/models/checkpoints"
CHECKPOINT_NAME="checkpoint.safetensors"

WORKFLOW_URL="https://huggingface.co/throwaway8463/LoRAs/resolve/main/Workflow%20-%20A%20(1).json"
WORKFLOW_DIR="/workspace/ComfyUI/workflows"

mkdir -p "$CHECKPOINT_DIR"
mkdir -p "$WORKFLOW_DIR"

# -------------------------
# Download & extract checkpoint
# -------------------------

if [ ! -f "$CHECKPOINT_DIR/$CHECKPOINT_NAME" ]; then
    echo "Downloading checkpoint..."
    wget -O "$CHECKPOINT_DIR/$CHECKPOINT_NAME" "$CHECKPOINT_URL"
else
    echo "Checkpoint already exists."
fi

# if [ ! -f "$CHECKPOINT_DIR/.installed" ]; then
#     echo "Downloading checkpoint..."
#     wget -O /checkpoint.safetebsirs "$CHECKPOINT_ZIP_URL"

#     # echo "Extracting checkpoint..."
#     # unzip -o /tmp/checkpoint.zip -d "$CHECKPOINT_DIR"

#     rm /tmp/checkpoint.zip
#     touch "$CHECKPOINT_DIR/.installed"
# else
#     echo "Checkpoint already installed."
# fi

# -------------------------
# Download workflow
# -------------------------

WORKFLOW_PATH="$WORKFLOW_DIR/default_workflow.json"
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
