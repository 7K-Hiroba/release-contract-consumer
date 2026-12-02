# Synthetic release contract consumer

`7K-Hiroba/release-contract-consumer` is an isolated, private, non-production
fixture for qualifying an exact immutable `7K-Hiroba/workflows` reusable
release candidate through an external consumer call.

It is not an application, a stable consumer, a template for adoption, or a
source of production readiness. No product or deployment ownership is attached
to this repository.

## Safety boundary

- Only generic synthetic app-config-v2 fixtures belong here.
- Producer workflow references must be full 40-character commit SHAs; mutable
  refs are forbidden.
- Registry namespaces, indexes, channels, clusters, and evidence must be
  isolated by run ID and attempt and used only for non-production CI.
- Stable/edge/latest aliases, stable tags, GitHub Releases, Pages, admission,
  deployment, and real consumer references are forbidden.
- A contract run requires both an exact producer candidate SHA and separate
  owner authorization. Creating this repository does not authorize a run.
- Existing `workflows`, `monitoring`, and `argocd` repositories and their
  release state are out of scope.

## Bootstrap state

The initial `main` baseline intentionally contains no workflows and no producer
reference. Fixture and caller changes remain gated until Coordination supplies
the exact immutable producer draft SHA.

The existing release App is `5765894`
(`7k-hiroba-release-automation`), installation `182107532`. Only this synthetic
repository may be added to its selected repositories; existing selections must
be preserved. No new App, PAT, key rotation, or permission expansion is allowed.
The App private key must be installed only by the owner through GitHub's secret
UI or another approved write-only owner/lease path. Its value must never appear
in source, logs, tickets, or agent output.
