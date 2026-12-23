FROM ghcr.io/lumina55-ai/noctnode-pytorch:2.15.0-py312-cuda13.2-ubuntu24.04-r4

# ComfyUI v0.49.0
RUN curl -fsSL https://codeload.github.com/Comfy-Org/ComfyUI/tar.gz/81ede5430d11d1b4020e8bf0d84fbf990896696e -o /tmp/comfyui.tar.gz \
 && echo '0ac4575f58f26ae2243329e38cc03bb96fbbbe27e3ad7c8e51a5ba2ead459aba  /tmp/comfyui.tar.gz' | sha256sum -c - \
 && mkdir /opt/ComfyUI \
 && tar -xzf /tmp/comfyui.tar.gz -C /opt/ComfyUI --strip-components=1 --no-same-owner \
 && rm /tmp/comfyui.tar.gz \
 && pip install --break-system-packages --no-cache-dir --root-user-action=ignore \
      -r /opt/ComfyUI/requirements.txt torch==2.15.0 torchvision==0.29.2 transformers==5.27.1 \
 && test -f /usr/lib/python3.12/EXTERNALLY-MANAGED \
 && pip check

LABEL org.opencontainers.image.source="https://github.com/Lumina55-AI/noctnode-comfyui"
