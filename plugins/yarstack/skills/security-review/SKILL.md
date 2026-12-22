---
name: security-review
description: Review a focused trust-boundary or exploit-path change without modifying it. Use when work introduces or materially changes untrusted input, privilege decisions, secret flow, dangerous sinks, or agent and tool capabilities.
---

# Security Review

Trace concrete exploit paths through the trust boundaries that a change touches. Stay read-only: do not rotate credentials, change live services, or run unsafe payloads.

## Workflow

1. Identify the assets, actors, privileges, and trust boundaries in scope.
2. Trace each untrusted source through parsing, validation, and authorization to dangerous sinks and side effects. Untrusted sources include user input, files, network responses, environment variables, other services, and, for agents, model output, fetched pages, and issue text.
3. For every changed entry point to a protected resource, confirm an authorization check on that resource, not only authentication, and confirm the tenant scope. Confirm that an error inside a security check denies access.
4. Follow secrets, command execution, paths, archives, network destinations, logs, and tool capabilities where they are part of a concrete path.

Use `dependency-review` for provenance, `infra-review` for infrastructure, and `rollout-readiness-review` for recovery.

## Result

For each confirmed path, report the severity, location, attacker prerequisites, exploit path, impact, and smallest safe correction. Keep hardening suggestions and unresolved evidence gaps separate. Say so when no path is confirmed, and name what you did not trace.
