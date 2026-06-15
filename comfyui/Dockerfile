# ComfyUI CPU‑only
FROM python:3.14-slim
ENV DEBIAN_FRONTEND=noninteractive

# System deps + build tools
RUN apt-get update && apt-get install -y \
    git \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Clone ComfyUI at build time
RUN git clone https://github.com/comfyanonymous/ComfyUI.git .

# Install ComfyUI deps (let pip resolve needed dependencies)
RUN pip install --no-cache-dir -r requirements.txt

# Extra deps ComfyUI actually uses at runtime

EXPOSE 8188

CMD ["python3", "main.py", "--listen", "0.0.0.0", "--cpu"]
