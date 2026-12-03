# Runtime smoke

This generic artifact-bound suite deploys `charts/contract-smoke` with the
`helm` adapter and performs a read-only HTTP request. Only the local `ci`
profile is executable by the reusable contract; no environment verifier or
deployment is configured here.
