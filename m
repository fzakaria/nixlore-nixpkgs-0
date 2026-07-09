From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_temporal:_1.30.5_=E2=86=92_1.31.2?=
Date: Thu, 09 Jul 2026 21:25:25 +0000
Message-ID: <538644.r4666860985@nixpkgs.nixlore.dev>
In-Reply-To: <538644@nixpkgs.nixlore.dev>
References: <538644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538644#pullrequestreview-4666860985
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change seems fine but should we add an entry in the release notes so users know they need to deal with the schema change?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538644 --additional-package temporal.tests`
Commit: `a82b1ad8e812a99adb1fd2a12aed2ff27371836a`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- temporal
- temporal.tests.temporal
- temporal.tests.version
