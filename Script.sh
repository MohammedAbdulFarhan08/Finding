Goal: try the Ubuntu 24 Base ARM build now that the 11.2.4 arm64 nessus packages are in S3, to see how far it gets through the Nessus step — install, and if the pipeline links at build time, manager registration. On-branch only, no merge, no push to main.

Context: the only thing holding the Ubuntu 24 Base ARM build (branch c5425849-ubuntu24-arm) was the missing arm64 nessus agent — now in the bucket at 11.2.4 (ubuntu1804_aarch64). But the role is still pinned to the non-existent 10.9.0/ubuntu1604 arm64 artifact (the d77ad5041 assumption), so that has to be corrected first.

Fix the nessus-agent role on-branch: make the agent version arch-conditional — amd64 stays 10.9.0/ubuntu1604 (untouched), arm64 → 11.2.4/ubuntu1804_aarch64, same conditional pattern as the existing suffix fix. On-branch commit fine; no merge, no push to main.
Pipeline prep before triggering — a code change alone isn't enough:
Make sure create_image is flipped to true on the aws-commercial Ubuntu 24 Base ARM row.
Concourse won't pick up the image-list/config change until the pipeline is RE-APPLIED with pt (the issue Victor hit — rebase/push alone doesn't update Concourse). Re-apply the pipeline before triggering. If pt itself errors or looks out of date, stop and flag it — don't try to update pt, that repo's Granite-locked.
Trigger the Ubuntu 24 Base ARM build on the branch (aws-commercial, --arm, code-prefix at the branch tree). Expected image: Golden-ARM-CDN2-SCS-Ubuntu-24.04-Base.
Watch these stages and report what each does:
nessus-agent install — does the 11.2.4 ubuntu1804_aarch64 deb install cleanly on Ubuntu 24.04 arm64;
the Nessus scan step — does the agent attempt or achieve a link to the manager (this is our compat signal; a red here is useful data, not something to fix);
whether it reaches AMI.

Rules: on any failure, capture the exact stage and error and STOP — no blind retries. Change nothing beyond the branch, no merge, no push to main, don't touch production image-lists or pipelines outside the branch scope. Report what each stage did and where it landed.
