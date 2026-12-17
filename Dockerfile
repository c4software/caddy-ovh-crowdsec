# Caddy with modules missing from the official image:
#   caddy-dns/ovh            wildcard certificates via the OVH DNS challenge
#   caddy-dns/cloudflare     same with the Cloudflare DNS challenge
#   caddy-crowdsec-bouncer   IP reputation and application firewall (AppSec)
#   caddy-ratelimit          per-client rate limiting
#   caddy-l4                 TCP/UDP proxy (layer4), with the CrowdSec matcher for it
# x/net and compress are replaced by their latest version: Caddy and the modules
# above ask for older ones, with known vulnerabilities
# Built on the machine that builds, for the platform asked (Go cross-compiles)
FROM --platform=$BUILDPLATFORM caddy:2-builder AS builder
ARG TARGETOS TARGETARCH
# Caddy release to build (the CI gives the latest one); by default the builder image's
ARG CADDY_RELEASE=
RUN CGO_ENABLED=0 GOOS=$TARGETOS GOARCH=$TARGETARCH xcaddy build "${CADDY_RELEASE:-$CADDY_VERSION}" \
    --with github.com/caddy-dns/ovh \
    --with github.com/caddy-dns/cloudflare \
    --with github.com/hslatman/caddy-crowdsec-bouncer/http \
    --with github.com/hslatman/caddy-crowdsec-bouncer/appsec \
    --with github.com/hslatman/caddy-crowdsec-bouncer/layer4 \
    --with github.com/mholt/caddy-l4 \
    --with github.com/mholt/caddy-ratelimit \
    --replace golang.org/x/net=golang.org/x/net@latest \
    --replace github.com/klauspost/compress=github.com/klauspost/compress@latest
# A module may pull in another Caddy version: stop here, before anything is published
RUN want="${CADDY_RELEASE:-$CADDY_VERSION}"; \
    got=$(go version -m /usr/bin/caddy | awk '$2 == "github.com/caddyserver/caddy/v2" { print $3 }'); \
    echo "Caddy built: $got, wanted: $want"; [ "$got" = "$want" ]

FROM caddy:2-alpine
# Alpine fixes not yet in the caddy image
RUN apk upgrade --no-cache
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
