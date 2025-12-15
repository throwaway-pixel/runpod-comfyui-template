FROM runpod/pytorch:2.0.1-py3.10-cuda11.8.0-devel-ubuntu22.04

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /workspace

# -------------------------
# System dependencies
# -------------------------
RUN apt-get update && apt-get install -y \
    git \
    wget \
    curl \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

# -------------------------
# Install ComfyUI
# -------------------------
RUN git clone https://github.com/comfyanonymous/ComfyUI.git /workspace/ComfyUI

RUN pip install --upgrade pip && \
    pip install -r /workspace/ComfyUI/requirements.txt

# -------------------------
# Install ComfyUI Manager
# -------------------------
RUN git clone https://github.com/ltdrdata/ComfyUI-Manager.git \
    /workspace/ComfyUI/custom_nodes/ComfyUI-Manager

# -------------------------
# Install rgthree-comfy
# -------------------------
RUN git clone https://github.com/rgthree/rgthree-comfy.git \
    /workspace/ComfyUI/custom_nodes/rgthree-comfy

# -------------------------
# Pre-download checkpoint (BUILD TIME)
# -------------------------
RUN mkdir -p /workspace/ComfyUI/models/checkpoints && \
    wget -O /workspace/ComfyUI/models/checkpoints/checkpoint.safetensors \
    https://huggingface.co/throwaway8463/LoRAs/resolve/main/checkpoint.safetensors

# -------------------------
# Install Jupyter
# -------------------------
RUN pip install jupyterlab notebook

# -------------------------
# Expose ports
# -------------------------
EXPOSE 8188 8888

# -------------------------
# Startup script
# -------------------------
COPY start.sh /start.sh
RUN chmod +x /start.sh

CMD ["/start.sh"]
