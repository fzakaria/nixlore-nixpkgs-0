From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-26.05] vigra: migrate to by-name, use strictDeps and finalAttrs
Date: Sun, 19 Jul 2026 21:07:08 +0000
Message-ID: <543589.c5017379141@nixpkgs.nixlore.dev>
In-Reply-To: <543589@nixpkgs.nixlore.dev>
References: <543589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543589#issuecomment-5017379141
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 543589 -a vigra.tests`
Commit: [`a54d4d7aecfc27839432e10184a1bc3a069da3d8`](https://github.com/NixOS/nixpkgs/commit/a54d4d7aecfc27839432e10184a1bc3a069da3d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a54d4d7aecfc27839432e10184a1bc3a069da3d8..pull/543589/head))
Merge: [`3a49adfa2de172dcd3bf3175a385f9547f088f17`](https://github.com/NixOS/nixpkgs/commit/3a49adfa2de172dcd3bf3175a385f9547f088f17)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/29700020327/attempts/1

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
:x: 1 package failed to build:

- vigra.tests.check
:white_check_mark: 2 packages built:

- saga
- vigra
