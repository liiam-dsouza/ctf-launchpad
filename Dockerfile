FROM kalilinux/kali-rolling

ENV DEBIAN_FRONTEND=noninteractive

# Update + core tools
RUN apt update && apt install -y \
    kali-linux-headless \
    kali-tools-top10 \
    git \
    curl \
    wget \
    vim \
    nano \
    net-tools \
    iputils-ping \
    dnsutils \
    nmap \
    gobuster \
    ffuf \
    dirsearch \
    sqlmap \
    john \
    hashcat \
    hydra \
    binwalk \
    exiftool \
    steghide \
    binutils \
    file \
    python3 \
    python3-pip \
    python3-venv \
    build-essential \
    gdb \
    && apt clean

# create a venv
RUN python3 -m venv /opt/venv

# activate and install Python packages
RUN /opt/venv/bin/pip install --no-cache-dir \
    pwntools \
    requests \
    flask

# Add venv to PATH
ENV PATH="/opt/venv/bin:$PATH"

# Nice-to-have tools
RUN git clone https://github.com/pwndbg/pwndbg /opt/pwndbg && \
    cd /opt/pwndbg && ./setup.sh || true

# Set working directory
WORKDIR /root

CMD ["/bin/bash"]
