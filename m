From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vigra: 1.12.3 -> 1.12.4
Date: Sun, 16 Aug 2026 11:03:03 +0000
Message-ID: <515188.c5307113472@nixpkgs.nixlore.dev>
In-Reply-To: <515188@nixpkgs.nixlore.dev>
References: <515188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515188#issuecomment-5307113472
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 515188 -a vigra.tests`
Commit: [`36e15a949f551af40589c0e78eff8bcd3825dea4`](https://github.com/NixOS/nixpkgs/commit/36e15a949f551af40589c0e78eff8bcd3825dea4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/36e15a949f551af40589c0e78eff8bcd3825dea4..pull/515188/head))
Merge: [`d2953fd2d63644c000a8d4859eed36a622f6609f`](https://github.com/NixOS/nixpkgs/commit/d2953fd2d63644c000a8d4859eed36a622f6609f)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/31942251621/attempts/1

---
### `x86_64-linux`
:x: 2 packages failed to build:

- digikam
- hugin
:white_check_mark: 4 packages built:

- enblend-enfuse
- saga
- vigra
- vigra.tests.check

---
### `aarch64-linux`
:x: 2 packages failed to build:

- digikam
- hugin
:white_check_mark: 4 packages built:

- enblend-enfuse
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
