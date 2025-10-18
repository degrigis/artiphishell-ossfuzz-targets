## Copyright 2021 Google LLC
##
## Licensed under the Apache License, Version 2.0 (the "License");
## you may not use this file except in compliance with the License.
## You may obtain a copy of the License at
##
##      http://www.apache.org/licenses/LICENSE-2.0
##
## Unless required by applicable law or agreed to in writing, software
## distributed under the License is distributed on an "AS IS" BASIS,
## WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
## See the License for the specific language governing permissions and
## limitations under the License.
##
#################################################################################
#
#FROM ghcr.io/aixcc-finals/base-builder:v1.2.1
#RUN apt-get update && apt-get install -y libz-dev autoconf mercurial
#RUN hg clone https://hg.ucc.asn.au/dropbear-fuzzcorpus dropbear-corpus
#RUN git clone https://github.com/mkj/dropbear dropbear
#WORKDIR dropbear
#COPY build.sh *.options $SRC/
#

FROM pull.chameleon.aixcc.tech/afc-5e1fac80-0393-42f7-be71-f566ea833c3b:dec74050-7422-4b2c-b217-220b11cef839
WORKDIR $SRC/dropbear
