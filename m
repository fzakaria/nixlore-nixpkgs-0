From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] pdns-recursor: 5.2.6 -> 5.2.7
Date: Sat, 17 Jan 2026 11:46:46 +0000
Message-ID: <479945.r3673897624@nixpkgs.nixlore.dev>
In-Reply-To: <479945@nixpkgs.nixlore.dev>
References: <479945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479945#pullrequestreview-3673897624
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Security only release, builds fine and tests are passing.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479945 --additional-package pdns-recursor.tests`
Commit: `42bb4a06d4a01d3dbfca9a19a9daef7cb7560374`

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- pdns-recursor
- pdns-recursor.tests.ncdns
- pdns-recursor.tests.pdns-recursor

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
