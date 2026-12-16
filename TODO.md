# TODO

- [ ] Move `infisical` to mise via `github:Infisical/infisical`; drop the
      `infisical/get-cli` tap + `brew "infisical"` from the Brewfile and the
      brew-script trust loop.
- [ ] Move `kubectl-argo-rollouts` to mise via `github:argoproj/argo-rollouts`;
      drop the `argoproj/tap` + `brew "kubectl-argo-rollouts"` likewise.
      (Verify the binary name resolves — may need a `bin =` hint.)
