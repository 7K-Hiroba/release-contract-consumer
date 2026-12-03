# Synthetic release contract consumer

`7K-Hiroba/release-contract-consumer` is an isolated, public, non-production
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

## Candidate preparation

This branch prepares the unmerged producer draft candidate
`da4f1cdb5069c709e61ee7df7b646e64a43c2918`, based on
`5402252160db6fa514fb3e49f99ac26ea87d9ce9`. This is an exact candidate pin, not
signed adoption or evidence that a contract run has occurred.

The generic `inari.hiroba.app.v2` fixture declares only chart, package, and
artifact-bound smoke capabilities. Chart install/upgrade inputs are generated
reproducibly with the candidate-pinned Helm toolchain. No extension, UI,
observability, template, stack, product, admission, or deployment component is
present.

`.github/workflows/contract.yml` is the candidate's authoritative rendered
caller with two non-semantic `v2.4.0-draft` comments required by the producer's
workflow-pin validator. Both reusable calls retain the literal full candidate
SHA. There are no caller-authored component or version overrides.

## Access and remaining gates

The existing release App is `5765894`
(`7k-hiroba-release-automation`), installation `182107532`. Only this synthetic
repository may be added to its selected repositories; existing selections must
be preserved. No new App, PAT, key rotation, or permission expansion is allowed.
The App private key must be installed only by the owner through GitHub's secret
UI or another approved write-only owner/lease path. Its value must never appear
in source, logs, tickets, or agent output.

The owner attests that org secret `HIROBA_RELEASE_PRIVATE_KEY` is visible to
public repositories. Repository variable `HIROBA_RELEASE_APP_ID` remains
`5765894`; only metadata was inspected. Existing public-safe rulesets and the
`ci-publish` environment are unchanged.

A future contract run still requires separate owner approval and a scoped App
token that proves selected-repository access before any contract mutation. This
preparation does not authorize workflow dispatch, Release-PR creation, registry
publication, protected-environment approval, signing, or channel movement.
