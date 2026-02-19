FROM ubuntu:noble

# available for multi platform images
ARG TARGETOS
ARG TARGETARCH

# credential to access hello2morrow download page
ARG HELLO_USER="hello2morrow site username from env var HELLO_USER"
ARG HELLO_PASS="hello2morrow site password from env var HELLO_PASS"
ARG CODEBASE="Path to the code to analyze" 

# you can give your preferred Sonargraph version on build
ARG SONARGRAPH_URL=""

# Set noninteractive mode
ENV DEBIAN_FRONTEND=noninteractive

# Install dependencies
RUN echo "SonarGraph download account:" ${HELLO_USER} && \
    apt-get update && apt-get install -y \
    x11-apps \
    dbus-x11 \
    libgtk-3-dev \
    libx11-dev \
    libxtst6 \
    libxrender1 \
    libxext6 \
    libc6-dev \
    liblzma-dev \
    git \
    curl \
    unzip \
    ca-certificates \
    build-essential \
    cmake \
    && mkdir -p /opt/sonargraph \
    && rm -rf /var/lib/apt/lists/*
#    llvm-toolchain-18 \

#    clang-3.8 \

# Set up Eclipse installation directory
WORKDIR /opt

# imitate manual browsing to download package
COPY sonargraph.download.sh /tmp
RUN --mount=type=cache,target=/var/cache \
    /tmp/sonargraph.download.sh ${TARGETARCH} ${TARGETOS} ${HELLO_USER} ${HELLO_PASS} ${SONARGRAPH_URL} && \
    rm -f /tmp/sonargraph.download.sh


# Default command
#CMD ["/opt/sonargraph/Sonargraph"]
