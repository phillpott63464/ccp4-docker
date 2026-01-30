FROM ubuntu:20.04

ENV DEBIAN_FRONTEND=noninteractive
ENV USER=user

WORKDIR /opt/ccp4

# Install wget and tar
RUN apt-get update && apt-get install -y wget tar

# Grab binary
RUN wget -O output.tar.gz "https://www.ccp4.ac.uk/download/download_file.php?os=linux&pkg=ccp4-x86_64&sid=666502fa2277019fe619773218138ed36df77d8c"

# Extract binaries
RUN tar xf output.tar.gz --strip-components=1

# Install dependencies (the first layer of hell)
RUN apt-get update && apt-get install -y \
    wget \
    gtk2.0 \
    libglib2.0-0 \
    libpango1.0-0 \
    libcairo2 \
    libatk1.0-0 \
    libgdk-pixbuf2.0-0 \
    libsm6 \
    libice6 \
    libxi6 \
    libfontconfig1 \
    libfreetype6 \
    libxext6 \
    libx11-6 \
    libglu1-mesa \
    libglu1-mesa-dev \
    guile-2.2 \
    bash \
    libxmu6 \
    libssl1.1\
    mesa-utils \
    && rm -rf /var/lib/apt/lists/*

# Disable GPU rendering
ENV LIBGL_ALWAYS_SOFTWARE=1

# Run binary
CMD ["/bin/bash"]

