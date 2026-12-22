---
name: infra-review
description: Review infrastructure-as-code and rendered deployment configuration without modifying it. Use before plan, apply, or deploy when targeting, replacement, state, availability, cost, ordering, or recovery blast radius may change.
---

# Infrastructure Review

Find the changes that can destroy, replace, expose, or disrupt something before anyone applies them. Never apply, deploy, or change cloud state, and do not expose sensitive plan output.

## Workflow

1. Trace the change from source to rendered configuration, and rank the changed resources by blast radius.
2. Check targeting, replacement and deletion, state migration, data protection, recovery from a partial apply, availability, and material cost.
3. Prefer an existing plan, such as one from CI, and read deletions from its machine-readable form, not its summary. For Terraform or OpenTofu:

   ```sh
   terraform show -json <planfile> | jq -r '.resource_changes[] | select(.change.actions | index("delete")) | "\(.address) \(.change.actions | join(","))"'
   ```

4. Run a new plan or dry run only when it is authorized. A local `terraform plan` needs cloud credentials and by default takes a state lock, which blocks other runs.
5. Before you claim that a change replaces a resource, confirm how that provider version treats the attribute.

Use `security-review` for exploit analysis, `dependency-review` for provenance, `ci-review` for CI, and `rollout-readiness-review` for runtime readiness.

## Result

Report each finding with its severity, location, redacted environment, blast radius, failure path, and smallest correction. Public exposure, privilege escalation, leaked secrets, unprotected destruction, unsafe state migration, and missing recovery are blocking. State the checks run and the limits of the evidence, or that nothing was found.
