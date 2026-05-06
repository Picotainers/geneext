FROM python:3.11-slim-bookworm AS builder

ARG GENEEXT_VERSION=v1.0.0
ARG GENEEXT_SHA256=41bacffb5a4343337280afa0f8b7a7d41c86c52f39111da39fb28b814e150218

ENV DEBIAN_FRONTEND=noninteractive \
    PATH=/opt/venv/bin:$PATH \
    PIP_NO_CACHE_DIR=1

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    ca-certificates \
    curl \
    r-base-core \
    r-cran-stringr \
    && rm -rf /var/lib/apt/lists/*

RUN python -m venv /opt/venv
RUN pip install --upgrade pip setuptools wheel
RUN pip install \
    gffutils \
    macs2 \
    numpy \
    pandas \
    pysam \
    pyyaml \
    rich

RUN curl -L --fail -o /tmp/geneext.tar.gz \
    "https://github.com/sebepedroslab/GeneExt/archive/refs/tags/${GENEEXT_VERSION}.tar.gz" \
    && echo "${GENEEXT_SHA256}  /tmp/geneext.tar.gz" | sha256sum -c - \
    && mkdir -p /opt \
    && tar -xzf /tmp/geneext.tar.gz -C /opt \
    && mv /opt/GeneExt-* /opt/GeneExt \
    && rm /tmp/geneext.tar.gz

FROM python:3.11-slim-bookworm

ENV DEBIAN_FRONTEND=noninteractive \
    PATH=/opt/venv/bin:$PATH \
    PYTHONPATH=/opt/GeneExt

RUN apt-get update && apt-get install -y --no-install-recommends \
    bedtools \
    ca-certificates \
    r-base-core \
    r-cran-stringr \
    samtools \
    && rm -rf /var/lib/apt/lists/*

COPY --from=builder /opt/venv /opt/venv
COPY --from=builder /opt/GeneExt /opt/GeneExt

WORKDIR /work

ENTRYPOINT ["python", "/opt/GeneExt/geneext.py"]
CMD ["--help"]
