From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftpm: fix Swift Testing on Darwin
Date: Mon, 12 Oct 2026 17:53:36 +0000
Message-ID: <573273.c6129648534@nixpkgs.nixlore.dev>
In-Reply-To: <573273@nixpkgs.nixlore.dev>
References: <573273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573273#issuecomment-6129648534
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573273 -p swiftpm --tests`
Commit: [`904628dc14a7c68fa70bd3afb11741d50623c500`](https://github.com/NixOS/nixpkgs/commit/904628dc14a7c68fa70bd3afb11741d50623c500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/904628dc14a7c68fa70bd3afb11741d50623c500..pull/573273/head))
Merge: [`e75a21e0e421bb1dcdce2ea30201302615ecbccd`](https://github.com/NixOS/nixpkgs/commit/e75a21e0e421bb1dcdce2ea30201302615ecbccd)

Triggered by @kinnrai (72676584)
Logs: https://github.com/kinnrai/nixpkgs-review-gha/actions/runs/38286123650/attempts/1

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- swiftpm.tests.backdeploy-references-stdlib
- swiftpm.tests.swift-testing
:white_check_mark: 1 package built:

- swiftpm
