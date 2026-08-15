From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: enable strictDeps, clean up
Date: Sat, 15 Aug 2026 20:03:03 +0000
Message-ID: <552682.c5303996366@nixpkgs.nixlore.dev>
In-Reply-To: <552682@nixpkgs.nixlore.dev>
References: <552682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552682#issuecomment-5303996366
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552682 --package pkgsMusl.gitMinimal --package pkgsi686Linux.git --package git --package pkgsMusl.gitFull --package pkgsi686Linux.gitFull --package gitFull --package pkgsMusl.git --package pkgsi686Linux.gitMinimal --package gitMinimal`
Commit: `c0c3749ea6d3f7597613b6428fddffad1c30cd54`

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- git
- gitFull
- gitMinimal
- pkgsMusl.git
- pkgsMusl.gitFull
- pkgsMusl.gitMinimal
- pkgsi686Linux.git
- pkgsi686Linux.gitFull
- pkgsi686Linux.gitMinimal

At least `gitMinimal` has unchanged CA hash (when `separateDebugInfo` is disabled).
