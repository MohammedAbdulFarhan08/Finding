Two separate investigations of the ARM nessus blocker reached opposite conclusions. Rework this and settle it with verified facts, not assertion.

Conclusion A: Tenable never built 10.9.0 for arm64 — 11.2.4 is the only version with an arm64 Linux agent — so matching 10.9.0 is impossible, and this is now a manager/agent compatibility decision.

Conclusion B: we need NessusAgent-10.9.0-ubuntu1604_aarch64.deb, it exists, the role's already pinned to 10.9.0 to match the amd64 agent, and that file just needs to land in packages/tenable/; 11.2.4 is newer than our 10.12.5 manager and won't register.

Both can't be true. The single factual question underneath: does Tenable actually publish a Nessus Agent at a version ≤ our 10.12.5 manager FOR arm64/aarch64, for the distros we need — Ubuntu, RHEL el10, SLES suse15?

Do not infer the answer from the role's expected filename (that's a derived string, not proof the artifact exists), and do not infer it from the fact that Steve's one download off tenable.com/downloads/nessus-agents only returned 11.2.4. Verify against primary sources: Tenable's agent downloads / older-versions listing, and Tenable's agent-to-manager compatibility matrix.

Facts to hold: manager is on 10.12.5; the amd64 agent is pinned to 10.9.0 in the role; all four ARM images are staged and build-held on this; Steve's download had arm64 only for el8/el9/ubuntu1804 at 11.2.4, and no el10 or suse15 arm64 at all.

I want: (1) the verified answer on whether a ≤10.12.5 arm64 agent exists for each of ubuntu / el10 / suse15; (2) what the compatibility matrix actually says about an agent being a major version newer than the manager — truly unsupported, or just not recommended; (3) whether arm64 can run a different version than amd64 if needed; (4) a reconciled recommendation. If you can't verify a point from available sources, say so plainly and state exactly what needs checking (e.g. the Tenable older-versions page behind the login) — don't assert. Investigate and lay out the risk before proposing any change; don't change anything yet.
