# f32c Open-Source FPGA Build Environment
# Uses oss-cad-suite for GHDL + Yosys + nextpnr-ecp5
#
# Build: docker build -t f32c-build .
# Run:   docker run -v ./f32c:/workspace/f32c f32c-build

FROM debian:bookworm-slim

# Install dependencies
RUN apt-get update && apt-get install -y \
    wget \
    curl \
    git \
    make \
    xz-utils \
    ca-certificates \
    libftdi1-2 \
    && rm -rf /var/lib/apt/lists/*

# Download and extract oss-cad-suite
WORKDIR /opt
RUN wget -q https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2024-12-17/oss-cad-suite-linux-x64-20241217.tgz \
    && tar -xzf oss-cad-suite-linux-x64-20241217.tgz \
    && rm oss-cad-suite-linux-x64-20241217.tgz

# Add oss-cad-suite to PATH
ENV PATH="/opt/oss-cad-suite/bin:${PATH}"

# Create workspace
WORKDIR /workspace

# Verify tools
RUN echo "=== Tool Versions ===" && \
    yosys --version && \
    ghdl --version | head -1 && \
    nextpnr-ecp5 --version && \
    ecppack --version

# Default command
CMD ["/bin/bash"]
