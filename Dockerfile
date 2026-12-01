FROM ubuntu:24.04
ENV SRC_ROOT=/home/otg/openapiart
ENV GOPATH=${SRC_ROOT}/.local
ENV PATH="${PATH}:${GOPATH}/go/bin"
RUN mkdir -p ${SRC_ROOT}
# Get project source, install dependencies and build it
COPY . ${SRC_ROOT}/
RUN apt-get update \
    && apt-get -y install --no-install-recommends apt-utils dialog 2>&1 \
    && apt-get -y install curl git vim unzip python-is-python3 python3-pip python3-venv
# Ubuntu 24.04 blocks pip installs into the system Python (PEP 668), so run
# do.py from a virtual environment
RUN python3 -m venv /opt/venv
ENV PATH="/opt/venv/bin:${PATH}"
WORKDIR ${SRC_ROOT}
RUN python do.py setup_ext
RUN python do.py build
CMD ["/bin/bash"]
