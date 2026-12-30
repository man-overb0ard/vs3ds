FROM --platform=linux/amd64 devkitpro/devkitarm:latest
RUN apt-get update && apt-get install -y g++ cmake ninja-build python3 git curl unzip zip zlib1g-dev
RUN cd /tmp && curl -fsSL -o m.zip https://github.com/3DSGuy/Project_CTR/releases/download/makerom-v0.18.4/makerom-v0.18.4-ubuntu_x86_64.zip && echo "dd596854718c195c6e3229286be485b122921715555af8ae5cf8e9a465d9f970  m.zip" | sha256sum -c \
 && curl -fsSL -o b.zip https://github.com/Epicpkmn11/bannertool/releases/download/v1.2.2/bannertool.zip && echo "e4259c08fe8944ebadd5f4b96f9a8603e5427338074cfc46323fbbc3410d51ed  b.zip" | sha256sum -c \
 && unzip m.zip makerom && unzip -j b.zip linux-x86_64/bannertool \
 && install -m755 makerom bannertool /usr/local/bin/ && rm -f *.zip makerom bannertool
RUN for t in makerom bannertool; do if ldd /usr/local/bin/$t 2>&1 | grep "not found"; then exit 1; fi; done
