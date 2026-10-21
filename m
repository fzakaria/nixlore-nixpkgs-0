From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] imgui: 1.91.4 -> 1.93.0
Date: Wed, 21 Oct 2026 06:03:49 +0000
Message-ID: <576692.c6309264064@nixpkgs.nixlore.dev>
In-Reply-To: <576692@nixpkgs.nixlore.dev>
References: <576692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576692#issuecomment-6309264064
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 576692`
Commit: [`909b5b0525fbd93fc79da038cc2c31fb6bc9b85f`](https://github.com/NixOS/nixpkgs/commit/909b5b0525fbd93fc79da038cc2c31fb6bc9b85f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/909b5b0525fbd93fc79da038cc2c31fb6bc9b85f..pull/576692/head))
Merge: [`2645e47b6834e4e187ce7e2305574109fe79f7f3`](https://github.com/NixOS/nixpkgs/commit/2645e47b6834e4e187ce7e2305574109fe79f7f3)

Triggered by @evanwporter (115374841)
Logs: https://github.com/evanwporter/nixpkgs-review-gha/actions/runs/39548372093/attempts/1

---
### `x86_64-linux`
:x: 10 packages failed to build:

- imgui
- imgui-file-dialog
- imnodes
- implot
- imtui
- python313Packages.dartsim
- dartsim
- python314Packages.dartsim
- sony-headphones-client
- comaps

---
### `aarch64-linux`
:x: 10 packages failed to build:

- imgui
- imgui-file-dialog
- imnodes
- implot
- imtui
- dartsim
- python313Packages.dartsim
- python314Packages.dartsim
- sony-headphones-client
- comaps

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 8 packages failed to build:

- dartsim
- imgui
- imgui-file-dialog
- imnodes
- implot
- imtui
- python313Packages.dartsim
- python314Packages.dartsim
