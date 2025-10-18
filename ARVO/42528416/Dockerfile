FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN git clone -q https://github.com/net-snmp/net-snmp net-snmp
RUN net-snmp/ci/install.sh
WORKDIR net-snmp
COPY build.sh $SRC/
COPY *.dict $SRC/
