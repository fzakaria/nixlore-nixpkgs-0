From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport 25.11] discord: fix darwin hash, enable strictDeps, fetch distros at build time
Date: Fri, 24 Apr 2026 14:30:17 +0000
Message-ID: <513083.c4313943647@nixpkgs.nixlore.dev>
In-Reply-To: <513083@nixpkgs.nixlore.dev>
References: <513083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513083#issuecomment-4313943647
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513083`
Commit: [`7b663b925a3d768211565000e943eb80c1f99343`](https://github.com/NixOS/nixpkgs/commit/7b663b925a3d768211565000e943eb80c1f99343) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b663b925a3d768211565000e943eb80c1f99343..pull/513083/head))
Merge: [`1e0904b5265942118f8261f9bc748a73d6b852ff`](https://github.com/NixOS/nixpkgs/commit/1e0904b5265942118f8261f9bc748a73d6b852ff)

Logs: https://github.com/FlameFlag/nixpkgs-review-gha/actions/runs/24894766318

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- discord-canary
- discord-development
- discord-ptb

  :white_check_mark: 1 package built:

- discord

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
