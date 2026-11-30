We're unblocking the ARM golden-image Nessus question, and before anything goes to Steve I want hard evidence gathered and tested from our own AWS side — not conclusions from docs. You have AWS access; use it.

The reframe that makes this cheap: the real unknown is "will our Nessus manager accept and register an agent on the 11.2.x line?" That question is architecture-independent — an agent links to the manager over the same API regardless of CPU. So we prove it on x86 first, using the 11.2.4 amd64 agent Steve already dropped in the bucket, before touching anything ARM. Keep three variables separate: (a) does the manager accept 11.2.x — test on x86; (b) does an arm64 artifact even exist per distro — inventory; (c) does the arm64 binary run on the arm64 OS — later, not this run.

Facts to work from, but verify the load-bearing ones yourself rather than trusting them:

Manager is believed to be on 10.12.5 — confirm its actual version directly.
amd64 golden images are believed to pin Nessus agent 10.9.0 — confirm what's actually installed and that those agents are registered and reporting to the manager. That's our known-good baseline pairing.
Steve downloaded 11.2.4 agents for all distros/arches into sap-core-images-binaries/packages/tenable/. The amd64 ones (el8/el9 x86_64, ubuntu1604_amd64) are what we use for the x86 compat test. The arm64 ones are el8/el9 aarch64 and ubuntu1804_aarch64 — believed no el10 aarch64 and no suse aarch64, which is part of what you're confirming.
The manager host + agent linking key live in the SSM params / Vault the security-agents-autoconfig role uses.

What I need you to find and test:

The real manager version, and the real agent version + registration status on current amd64 production images (our working baseline).
The decisive test: on a throwaway x86 instance, install the 11.2.4 amd64 agent from the bucket, link it to our manager, and confirm whether it registers and reports. This is the arch-independent answer to whether the manager accepts the 11.2.x line.
Whether the el9 aarch64 agent installs and runs on a RHEL 10 arm64 instance — tells us if RHEL 10 ARM has a path without an el10 artifact ever existing.
Confirmed artifact availability per distro/arch, across the Tenable feed and our bucket: Ubuntu arm64, RHEL arm64 (any el10, or only el8/el9), SLES arm64 (believed none at any version — confirm).

Guardrails:

Investigate and test only. Make NO changes to production golden images, the Nessus manager configuration, any role code, image-lists, pipelines, or any branch. No commits, no pushes, no triggering golden-image builds.
Test resources are fine and expected, but keep them minimal and clearly named as throwaway, and tear them down after — terminate test instances, unlink and remove any test agent from the manager when done.
Before the one state-changing step — linking a test agent to the manager — state the blast radius and confirm it's safe and reversible; if a non-prod manager exists, prefer it. Stop and flag if anything looks like it would touch production.
Report back with actual evidence — versions you queried, registration status you observed, install results — and mark clearly what's verified vs still open. Propose the per-distro decision, but change nothing.
