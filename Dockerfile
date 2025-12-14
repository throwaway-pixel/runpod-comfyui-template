FROM runpod/pytorch:2.1.0-cuda12.1-cudnn8-runtime

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /workspace

# -------------------------
# System packages
# -------------------------
RUN apt-get update && apt-get install -y \
    git \
    wget \
    unzip \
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
# Install rgthree-comfy custom node
# -------------------------
RUN git clone https://github.com/rgthree/rgthree-comfy.git \
    /workspace/ComfyUI/custom_nodes/rgthree-comfy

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
