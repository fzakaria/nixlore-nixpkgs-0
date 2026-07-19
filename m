From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vigra: migrate to by-name, use strictDeps and finalAttrs
Date: Sun, 19 Jul 2026 10:23:00 +0000
Message-ID: <540525.c5015354217@nixpkgs.nixlore.dev>
In-Reply-To: <540525@nixpkgs.nixlore.dev>
References: <540525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540525#issuecomment-5015354217
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540525 -a vigra.tests`
Commit: [`a8c1bfc86cd7d2a8a76b068b5f623bd2a19472ea`](https://github.com/NixOS/nixpkgs/commit/a8c1bfc86cd7d2a8a76b068b5f623bd2a19472ea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8c1bfc86cd7d2a8a76b068b5f623bd2a19472ea..pull/540525/head))
Merge: [`cc6bcbe39ecbc85e9d70de5a6bfe3eba8bf4bca3`](https://github.com/NixOS/nixpkgs/commit/cc6bcbe39ecbc85e9d70de5a6bfe3eba8bf4bca3)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/29680119186/attempts/1

---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- digikam
- enblend-enfuse
- hugin
- saga
- vigra
- vigra.tests.check

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- digikam
- enblend-enfuse
- hugin
- saga
- vigra
- vigra.tests.check

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- saga
- vigra.tests.check
:white_check_mark: 1 package built:

- vigra
