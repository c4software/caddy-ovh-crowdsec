# Caddy with modules missing from the official image:
#   caddy-dns/ovh            wildcard certificates via the OVH DNS challenge
#   caddy-dns/cloudflare     same with the Cloudflare DNS challenge
#   caddy-crowdsec-bouncer   IP reputation and application firewall (AppSec)
#   caddy-ratelimit          per-client rate limiting
#   caddy-l4                 TCP/UDP proxy (layer4), with the CrowdSec matcher for it
# Built on the machine that builds, for the platform asked (Go cross-compiles)
FROM --platform=$BUILDPLATFORM caddy:2-builder AS builder
ARG TARGETOS TARGETARCH
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH xcaddy build \
    --with github.com/caddy-dns/ovh \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec \
    --with github.com/hslatman/caddy-crowdsec-bouncer/layer4 \
    --with github.com/mholt/caddy-l4 \
    --with github.com/mholt/caddy-ratelimit

FROM caddy:2-alpine
# Alpine fixes not yet in the caddy image
RUN apk upgrade --no-cache
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
