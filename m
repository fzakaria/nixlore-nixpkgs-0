From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.appthreat-vulnerability-db: 6.7.2 -> 7.0.0
Date: Fri, 23 Oct 2026 04:59:16 +0000
Message-ID: <557430.c6357758206@nixpkgs.nixlore.dev>
In-Reply-To: <557430@nixpkgs.nixlore.dev>
References: <557430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557430#issuecomment-6357758206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557430`
Commit: [`6a2624551ec6979d4a22a1110101952b4cfbf974`](https://github.com/NixOS/nixpkgs/commit/6a2624551ec6979d4a22a1110101952b4cfbf974) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a2624551ec6979d4a22a1110101952b4cfbf974..pull/557430/head))
Merge: [`a9a2616b5a62d275ec3f50d5ecf495e63d65ce4a`](https://github.com/NixOS/nixpkgs/commit/a9a2616b5a62d275ec3f50d5ecf495e63d65ce4a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39902753982/attempts/1

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-server-lib
- python314Packages.ds-analysis-lib
- python313Packages.ds-server-lib

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-server-lib
- dep-scan
- python314Packages.ds-analysis-lib

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
