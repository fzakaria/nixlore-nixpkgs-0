From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podofo{,0}: fix darwin build with std::from_chars polyform
Date: Thu, 05 Nov 2026 13:16:36 +0000
Message-ID: <583607.c6658961005@nixpkgs.nixlore.dev>
In-Reply-To: <583607@nixpkgs.nixlore.dev>
References: <583607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583607#issuecomment-6658961005
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8e518bc`](https://github.com/Defelo/nixpkgs-review-gha/commit/8e518bcdad177537b572b2450ea2e67df0dc24f4))

Command: `nixpkgs-review pr 583607`
Commit: [`d3058d942bdaea7bc126981628cdbdd14145f382`](https://github.com/NixOS/nixpkgs/commit/d3058d942bdaea7bc126981628cdbdd14145f382) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3058d942bdaea7bc126981628cdbdd14145f382..pull/583607/head))
Merge: [`df12251e3be7babfaae373736155331f061537b4`](https://github.com/NixOS/nixpkgs/commit/df12251e3be7babfaae373736155331f061537b4)

Triggered by @kuflierl (41301536)
Logs: https://github.com/kuflierl/nixpkgs-review-gha/actions/runs/42032278469/attempts/1

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- cie-middleware-linux
:white_check_mark: 3 packages built:

- pdfmixtool
- podofo
- podofo0
