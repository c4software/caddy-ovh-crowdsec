# caddy-ovh-crowdsec

[Caddy](https://caddyserver.com) image with these extra modules:

- [caddy-dns/ovh](https://github.com/caddy-dns/ovh): DNS challenge with OVH (wildcard certificates)
- [caddy-dns/cloudflare](https://github.com/caddy-dns/cloudflare): DNS challenge with Cloudflare
- [caddy-crowdsec-bouncer](https://github.com/hslatman/caddy-crowdsec-bouncer): CrowdSec bouncer (`http`) and AppSec (`appsec`)
- [caddy-ratelimit](https://github.com/mholt/caddy-ratelimit): rate limiting
- [caddy-l4](https://github.com/mholt/caddy-l4): TCP/UDP proxy (`layer4` global option), with the CrowdSec `layer4` matcher

Always built from the latest stable Caddy release. Rebuilt when a release comes out or `caddy:2-alpine` or `caddy:2-builder` change (checked daily), and every Monday for the latest module versions.

```
docker pull ghcr.io/c4software/caddy-ovh-crowdsec:latest
```

Tags: `latest` and the build date (`YYYYMMDD`). Platforms: `linux/amd64`, `linux/arm64`.
