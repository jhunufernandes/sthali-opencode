FROM node:25.9.0-bookworm-slim AS node_image

FROM python:3.14.3-slim-bookworm

RUN apt-get update && apt-get install -y --no-install-recommends \
    git \
    ca-certificates \
    libatomic1 \
    && rm -rf /var/lib/apt/lists/*

COPY --from=node_image /usr/local/ /usr/local/

RUN npm install -g opencode-ai

COPY ./entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh

WORKDIR /workspace

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
