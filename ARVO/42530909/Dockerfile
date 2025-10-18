FROM ghcr.io/aixcc-finals/base-builder:v1.0.0
RUN apt update -y && apt install git ca-certificates -y && git config --global http.sslVerify false && git config --global --add safe.directory '*'
RUN apt-get update -y
RUN apt-get update &&     apt-get install -y --no-install-recommends bison 	flex 	gawk 	gettext 	make 	libaudit-dev 	libbz2-dev 	libcap-dev 	libcap-ng-dev 	libglib2.0-dev 	libpcre2-dev
RUN git clone https://github.com/SELinuxProject/selinux
RUN bash -cx 'pushd /src/selinux ; (git reset --hard 89dd980c1e9a800f104c1db2b4c9e77be532ca35) || (commit=$(git log --before='2023-12-07T00:00:00-03:00' --format='%H' -n1) && git reset --hard $commit || exit 99) ;  (git submodule init && git submodule update --force) ;popd'
WORKDIR selinux
COPY build.sh $SRC/
