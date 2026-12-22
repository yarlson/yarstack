---
name: dependency-review
description: Review dependency necessity, identity, provenance, and reproducibility without modifying them. Use when manifests, lockfiles, vendor state, generated dependency state, registries, fetched tools, or version pins change.
---

# Dependency Review

Show that each changed dependency is needed, is the intended project, and resolves the same way on every build. Never install packages, run lifecycle scripts, or regenerate lockfiles without authority.

For each added, removed, or changed dependency or tool, check:

1. **Need:** name its consumer. A dependency that a few lines or an existing dependency could replace is a finding.
2. **Identity:** the exact name, source repository, and publisher are the intended ones. Code models invent plausible package names, so a name that is in no registry or belongs to another publisher is a blocking finding.
3. **Health:** it is maintained, and its license fits the repository.
4. **Reproducibility:** manifests, lockfiles, checksums, and vendored code agree, and pins follow the repository's policy. Flag floating versions, Git or URL sources, fetched installers, and lifecycle scripts.
5. **Known vulnerabilities:** run the repository's configured audit command when it has one.

Use `security-review` for exploitability, `ci-review` for CI machinery, `infra-review` for infrastructure, and `rollout-readiness-review` for runtime compatibility. Do not recommend unrelated upgrades or new scanners.

Report each finding with its location, evidence, consequence, and smallest correction, or say that there is none. Call the result inconclusive when provenance data is unavailable.
