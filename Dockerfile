# The simulator's image. Build context is the repo root:   docker build -t plant-sim-s7-siemens .
# (docker compose up --build does this; the release workflow builds it for amd64 and arm64.)

# build on the runner's own platform: the output is plain JS (prebuilt native addons ship for every arch), and
# running npm under QEMU for arm64 crashes with "Illegal instruction"
FROM --platform=$BUILDPLATFORM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund
COPY . .

FROM node:22-alpine
# the release this image belongs to (the release workflow passes it); the page header shows it
ARG SIM_VERSION=
ENV SIM_VERSION=${SIM_VERSION}
ENV NODE_ENV=production \
    UI_PORT=8080 \
    PROTOCOL_PORT=102 \
    OPCUA_PORT=4840 \
    STATE_FILE=/data/config.json
WORKDIR /app
COPY --from=build /app ./
RUN mkdir -p /data && chown node:node /data
USER node
VOLUME /data
# 8080 = config UI + control API; 102 = S7comm (ISO-on-TCP); 4840 = the CPU's OPC UA server (1500 /
# 1200 presets). Binding 102 as `node` needs the sysctl
# net.ipv4.ip_unprivileged_port_start=0 (set in docker-compose.yml; with docker run: --sysctl ...).
EXPOSE 8080 102 4840
HEALTHCHECK --interval=15s --timeout=3s --start-period=10s CMD wget -qO- http://127.0.0.1:8080/api/health >/dev/null || exit 1
CMD ["node", "src/main.mjs"]
