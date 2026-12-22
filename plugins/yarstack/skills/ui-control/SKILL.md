---
name: ui-control
description: Verify graphical browser, desktop, or Electron behavior through the actual interface. Use when screenshot, accessibility, console, network, trace, or browser-driven evidence is required; not for terminal-hosted interfaces, which belong to cli-control.
---

# UI Control

Verify behavior through the real graphical interface, without changing production code.

1. Identify the surface, the build or session, and the behavior to prove. Reuse the running surface when it is the target.
2. In a real authenticated session, an action can be an external write. Perform only the interactions that the user asked you to verify, through the interface. Without explicit authority, do not submit valid data, send, purchase, delete, or change settings beyond them, and never send requests directly to the server.
3. Use the repository's harness first, then the host's browser tools, or Playwright when it is already installed. Do not install automation for a one-off probe. Locate controls by role, label, or stable identifier.
4. After each action, wait for its observable result, not a fixed delay.
5. Capture the smallest evidence that shows the behavior in the running interface. Markup or source code does not show behavior.
6. Check loading, empty, error, keyboard, focus, and responsive states only when they matter to the contract.
7. Remove only what this workflow created, and do not keep sensitive evidence.

Use `behavior-implement` for authorized fixes, and `code-review` for evidence sufficiency.

Report the surface, the actions, the observed result, the evidence, and the limits. Label a general rule that you infer from observations as an inference, and name the inputs you tried.
