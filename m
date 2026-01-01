From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: use the same version of Node.js for everywhere
Date: Thu, 01 Jan 2026 15:36:42 +0000
Message-ID: <475880.r3621923136@nixpkgs.nixlore.dev>
In-Reply-To: <475880@nixpkgs.nixlore.dev>
References: <475880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475880#pullrequestreview-3621923136
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 475880`
Commit: `4e362566c87c2af961c53396357d94e48c1798e8`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- actual-server

Tests succeed:
```
nix-build -A nixosTests.actual
/nix/store/lpffn56d1wcmi5f7n7jm8q771awnrm47-vm-test-run-actual
```

Reviewed-by: oddlama <oddlama@users.noreply.github.com>
