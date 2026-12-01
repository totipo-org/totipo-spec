# Optional jailed Codex flake

**BUILD_NIX_CI.** Work began on clean `main` at
`8d830d7406779b9a861fe822831f3e15d08dffa8`, protocol v1/r19.
The [tooling report](SPEC_TOOLING_SIMPLIFICATION_REPORT.md) records an earlier
human Nix pass. The root lockfile has changed since that result.

The Linux launcher follows [PeerUnlock's optional agent flake](https://github.com/peerunlock/peerunlock/blob/4028e905c705de7c454b2f2c83051c7156e80333/tools/agents/flake.nix).
It takes the Go tool list from Totipo's default development shell. The agent
lockfile retains the existing agent pins and follows the local project's
Nixpkgs input. The jail adds the project's wrapped C compiler for Linux
`go test -race`, which requires cgo. The wrapper supplies its runtime libraries.

The two lock graphs were compared once with the starting lock. Project and
agent dependency pins matched. A separate comparison confirmed byte identity
for the qualification source filter, derivations, checks, and protected source
inputs. The only new files under `tools/` are the agent flake and its lock.
Root `go.mod`, `go.sum`, and `go.work.sum` were absent at both boundaries.

Baseline, focused and final Go checks, generation, and Python tests each had
zero executions. The change affects Nix packaging only. An initial lock-editing
command could not start because Python was unavailable. The split used jq.
Agent Nix executions were zero. The human root gate (`nix flake check`) and
Linux launcher smoke test (`nix run ./tools/agents#jailed-codex -- --version`)
are pending, with zero human runs reported. Remote CI was not queried.
