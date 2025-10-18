FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update && apt upgrade -y   && apt install -y build-essential clang llvm
ARG LLVM_VER=15.0.6
RUN cd /opt   && wget https://github.com/llvm/llvm-project/releases/download/llvmorg-${LLVM_VER}/clang+llvm-${LLVM_VER}-x86_64-linux-gnu-ubuntu-18.04.tar.xz
RUN cd /opt   && tar -xvf clang+llvm-${LLVM_VER}-x86_64-linux-gnu-ubuntu-18.04.tar.xz   && mv clang+llvm-${LLVM_VER}-x86_64-linux-gnu-ubuntu-18.04 llvm-${LLVM_VER}   && rm clang+llvm-${LLVM_VER}-x86_64-linux-gnu-ubuntu-18.04.tar.xz
ARG WASM_TOOLS_VER=1.205.0
RUN cd /opt   && wget https://github.com/bytecodealliance/wasm-tools/releases/download/v${WASM_TOOLS_VER}/wasm-tools-${WASM_TOOLS_VER}-x86_64-linux.tar.gz
RUN cd /opt   && tar -xvf wasm-tools-${WASM_TOOLS_VER}-x86_64-linux.tar.gz   && mv wasm-tools-${WASM_TOOLS_VER}-x86_64-linux wasm-tools   && rm wasm-tools-${WASM_TOOLS_VER}-x86_64-linux.tar.gz   && ln -s /opt/wasm-tools/wasm-tools /usr/local/bin/wasm-tools
RUN git clone https://github.com/bytecodealliance/wasm-micro-runtime wamr
RUN bash -cx 'pushd /src/wamr ; (git reset --hard 54b0e73cb9140a63968146a1581754bba2a47d10) || (commit=$(git log --before='2024-06-12T06:12:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR wamr
COPY build.sh $SRC/
