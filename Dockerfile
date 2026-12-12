FROM ubuntu:latest

RUN apt update && \
    apt install -y --no-install-recommends python3 python3-pip llvm clang lld make curl netcat-openbsd qemu-system-misc qemu-system-x86 qemu-utils && \
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y && \
    rm -rf /var/lib/apt/lists/*

RUN pip3 install --break-system-packages jinja2 lark colorama pytest pytest-flakefinder

WORKDIR /work
CMD ["/bin/bash"]