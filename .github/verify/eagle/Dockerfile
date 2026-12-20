# Libraries of EAGLE 7.7.0's time (OpenSSL 1.0, libjpeg 8, libpng 12). EAGLE itself is mounted, not copied.
FROM ubuntu:16.04
RUN apt-get update -qq && DEBIAN_FRONTEND=noninteractive apt-get install -y -qq --no-install-recommends \
    libssl1.0.0 libjpeg8 libpng12-0 libstdc++6 zlib1g libx11-6 libx11-xcb1 libxext6 libxrender1 libxrandr2 \
    libxcursor1 libxi6 libxfixes3 libxinerama1 libxcomposite1 libxdamage1 libxss1 libxtst6 libsm6 libice6 \
    libxkbcommon-x11-0 libfreetype6 libfontconfig1 libglib2.0-0 libdbus-1-3 libcups2 libnss3 libasound2 \
    libgl1-mesa-glx libglu1-mesa fonts-dejavu-core fontconfig > /dev/null
