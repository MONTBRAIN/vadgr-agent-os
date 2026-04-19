FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive \
    DISPLAY=:0 \
    PYTHONUNBUFFERED=1 \
    PIP_BREAK_SYSTEM_PACKAGES=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    xvfb \
    openbox \
    x11vnc \
    xdotool \
    scrot \
    fluxbox \
    python3 \
    python3-pip \
    python3-gi \
    gir1.2-atspi-2.0 \
    git \
    curl \
    wget \
    ca-certificates \
    nodejs \
    npm \
    at-spi2-core \
    dbus-x11 \
    libgl1 \
    libglib2.0-0 \
    libnss3 \
    libxss1 \
    libasound2t64 \
    fonts-liberation \
    && rm -rf /var/lib/apt/lists/*

# Install Chrome (headful, for agents to drive)
RUN wget -q -O /tmp/chrome.deb https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb \
    && apt-get update \
    && apt-get install -y --no-install-recommends /tmp/chrome.deb \
    && rm -f /tmp/chrome.deb \
    && rm -rf /var/lib/apt/lists/*

RUN pip install --no-cache-dir vadgr-computer-use

RUN useradd -m -s /bin/bash agent \
    && mkdir -p /work/output /work/input \
    && chown -R agent:agent /work

COPY docker/entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

USER agent
WORKDIR /work

EXPOSE 8000 5900

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["--transport", "sse", "--port", "8000"]
