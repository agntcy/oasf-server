# Changelog

All notable changes to the OASF server are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the server follows [Semantic Versioning](https://semver.org/spec/v2.0.0.html) from `v2.0.0` on. See [RELEASE.md](./RELEASE.md).

Releases up to `v1.x` shipped the server bundled with a schema from [agntcy/oasf](https://github.com/agntcy/oasf), and their history is in that repository's [CHANGELOG.md](https://github.com/agntcy/oasf/blob/main/CHANGELOG.md). Those tags are kept here as `bundle/v*`. The [announcement](https://github.com/agntcy/oasf/discussions/560) describes the split and how to upgrade.

## Unreleased

## [v2.1.0](https://github.com/agntcy/oasf-server/releases/tag/v2.1.0) and [helm/v2.1.0](https://github.com/agntcy/oasf-server/releases/tag/helm/v2.1.0) - 2026-12-17

Supported schema versions: `1.2.0` (default), `1.1.0`, `1.0.0` and `0.8.0`, from the `ghcr.io/agntcy/oasf-schema` images of the same tags. See [schema-versions.json](./schema-versions.json).

### Added

- Schema `1.2.0` is supported and is the default, from the `ghcr.io/agntcy/oasf-schema:1.2.0` image. CI tests the server against it ([#45](https://github.com/agntcy/oasf-server/pull/45)).
- `URL_SCHEME` sets the scheme of the server's public URL, for example `https` behind a TLS-terminating ingress. `URL_PORT` then defaults to `443` ([#10](https://github.com/agntcy/oasf-server/pull/10)).

### Changed

- The chart's `image.tag` names the server release it deploys (`v2.0.0`) instead of being empty, so upgrading the server means changing that one value ([#11](https://github.com/agntcy/oasf-server/pull/11)).

### Fixed

- Generated `record` samples no longer repeat a locator type, which the validator rejects ([#8](https://github.com/agntcy/oasf-server/pull/8)).
- The Validate button on object and class pages opens the Swagger UI (`/doc`, or `/<version>/doc` on a versioned page) instead of the removed `/doc/index.html` ([#9](https://github.com/agntcy/oasf-server/pull/9)).
- `/api/version` and `/api/versions` report the public URL without its scheme's default port, and no longer with port `8000` when the image listens on `8080` ([#10](https://github.com/agntcy/oasf-server/pull/10)).
- An extension class that extends a category from its own extension by its bare name, such as `"extends": "example_verticals"`, gets that category and a uid computed from it, instead of no category and a uid in category `0` ([#32](https://github.com/agntcy/oasf-server/pull/32)).
- A relative `SCHEMA_EXTENSION` path is always resolved against `SCHEMA_DIR`, as documented. It was tried against the working directory first, so a directory of the same name there silently replaced the schema's extensions ([#33](https://github.com/agntcy/oasf-server/pull/33)).

### Security

- The image is built on Alpine `3.23.8`, which ships OpenSSL `3.5.9-r1` with fixes for CVE-2026-95691, CVE-2026-95692, CVE-2026-107496, CVE-2026-88822 and CVE-2026-88823 ([#18](https://github.com/agntcy/oasf-server/pull/18)).
- The HTML pages send a `Content-Security-Policy` header ([#18](https://github.com/agntcy/oasf-server/pull/18)).
- Phoenix is updated from `1.7.24` to `1.8.19`, with fixes for CVE-2026-128361, CVE-2026-129344 and CVE-2026-121807 ([#21](https://github.com/agntcy/oasf-server/pull/21), [#38](https://github.com/agntcy/oasf-server/pull/38)).

## [v2.0.0](https://github.com/agntcy/oasf-server/releases/tag/v2.0.0) and [helm/v2.0.0](https://github.com/agntcy/oasf-server/releases/tag/helm/v2.0.0) - 2026-10-22

Supported schema versions: `1.1.0` (default), `1.0.0` and `0.8.0`, from the `ghcr.io/agntcy/oasf-schema` images of the same tags. See [schema-versions.json](./schema-versions.json). CI tests the server against each of them ([#3](https://github.com/agntcy/oasf-server/pull/3), merged as part of [#2](https://github.com/agntcy/oasf-server/pull/2)).

### Changed

- **BREAKING:** the server image no longer contains a schema. Mount one at `SCHEMA_DIR` (`/app/schema` in the image), from a host directory or an `oasf-schema` image ([#1](https://github.com/agntcy/oasf-server/pull/1)).
- **BREAKING:** the server refuses to start, with a clear error and a non-zero exit status, when `SCHEMA_DIR` has no `version.json` ([#1](https://github.com/agntcy/oasf-server/pull/1)).
- The server is versioned independently of the schema, starting at `2.0.0` ([#1](https://github.com/agntcy/oasf-server/pull/1)).
- **BREAKING:** Helm chart v2. `image.versions` is replaced by `schema.versions`: one server image (`image.tag`, defaulting to the chart's `appVersion`) serves every version, each mounted from the `oasf-schema` image tagged with its schema version (or `tag`), optionally pinned by digest. `schema.mount` picks an init container (default) or an image volume (Kubernetes 1.35+). Resource names and ingress paths are unchanged. Rendering fails without versions, on duplicates or with more than one default ([#4](https://github.com/agntcy/oasf-server/pull/4)).
- The chart runs the server as non-root with a read-only root filesystem by default ([#4](https://github.com/agntcy/oasf-server/pull/4)).
- The chart is published as `oci://ghcr.io/agntcy/oasf-server/helm-charts/oasf` ([#4](https://github.com/agntcy/oasf-server/pull/4)).

### Fixed

- The chart's HPA ignored `targetCPUUtilizationPercentage` and `targetMemoryUtilizationPercentage` because of a typo in the template ([#4](https://github.com/agntcy/oasf-server/pull/4)).
- Cap the BEAM port table at 65536 with `+Q`, so the server's memory no longer grows with the runtime's open-file limit ([#2](https://github.com/agntcy/oasf-server/pull/2)).
- Image cleanup could delete release, `main` and `latest` images, or the platform manifests behind them ([#5](https://github.com/agntcy/oasf-server/pull/5), merged as part of [#4](https://github.com/agntcy/oasf-server/pull/4)).
