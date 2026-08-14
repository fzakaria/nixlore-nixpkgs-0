From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swayfx-unwrapped: 0.5.3 -> 0.6, scenefx{,_0_4,_0_5}: drop 0.4, move to pkgs/by-name, make 0_5 an alias
Date: Fri, 14 Aug 2026 14:23:02 +0000
Message-ID: <549685.c5294402363@nixpkgs.nixlore.dev>
In-Reply-To: <549685@nixpkgs.nixlore.dev>
References: <549685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549685#issuecomment-5294402363
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ac985e1`](https://github.com/Defelo/nixpkgs-review-gha/commit/ac985e1d141cc79d2534cb297b5a43c1fdf9493b))

Command: `nixpkgs-review pr 549685 -a swayfx.passthru.tests.basic -a swayfx-unwrapped.passthru.tests.basic -a swayfx.passthru.tests.version -a swayfx-unwrapped.passthru.tests.version`
Commit: [`c2de1d88b5f5bc401b158be7ea4d8b9a6424ca39`](https://github.com/NixOS/nixpkgs/commit/c2de1d88b5f5bc401b158be7ea4d8b9a6424ca39) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2de1d88b5f5bc401b158be7ea4d8b9a6424ca39..pull/549685/head))
Merge: [`0333a0c5139eda40cb5ae3008b0e90b35473ffe1`](https://github.com/NixOS/nixpkgs/commit/0333a0c5139eda40cb5ae3008b0e90b35473ffe1)

Triggered by @quantenzitrone (74491719)
Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/31808875925/attempts/1

---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- swayfx
- swayfx-unwrapped
- swayfx.passthru.tests.basic (swayfx-unwrapped.passthru.tests.basic)
- swayfx.passthru.tests.version (swayfx-unwrapped.passthru.tests.version)

---
### `aarch64-linux`
:fast_forward: 2 packages marked as broken and skipped:

- swayfx-unwrapped.passthru.tests.basic
- swayfx.passthru.tests.basic
:white_check_mark: 3 packages built:

- swayfx
- swayfx-unwrapped
- swayfx.passthru.tests.version (swayfx-unwrapped.passthru.tests.version)

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 4 packages marked as broken and skipped:

- swayfx-unwrapped.passthru.tests.basic
- swayfx-unwrapped.passthru.tests.version
- swayfx.passthru.tests.basic
- swayfx.passthru.tests.version
