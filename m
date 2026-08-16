From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.fetchers.normalizeHash: move assertions down to outputHash and outputHashAlgo values
Date: Sun, 16 Aug 2026 11:03:27 +0000
Message-ID: <553249.c5307114997@nixpkgs.nixlore.dev>
In-Reply-To: <553249@nixpkgs.nixlore.dev>
References: <553249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553249#issuecomment-5307114997
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 553249`
Commit: [`dd56e010cf006731fb00e9671b3558b9e4c3f872`](https://github.com/NixOS/nixpkgs/commit/dd56e010cf006731fb00e9671b3558b9e4c3f872) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dd56e010cf006731fb00e9671b3558b9e4c3f872..pull/553249/head))
Merge: [`11d321f2c38cae16989db7e3ec0be08d3f0135c6`](https://github.com/NixOS/nixpkgs/commit/11d321f2c38cae16989db7e3ec0be08d3f0135c6)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/31942940545/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests
