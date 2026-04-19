From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsync: fix darwin build for C23
Date: Sun, 19 Apr 2026 14:14:29 +0000
Message-ID: <511377.c4276087766@nixpkgs.nixlore.dev>
In-Reply-To: <511377@nixpkgs.nixlore.dev>
References: <511377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511377#issuecomment-4276087766
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511377`
Commit: [`606ddc034ae0439dc88b6226706aa654f9845fea`](https://github.com/NixOS/nixpkgs/commit/606ddc034ae0439dc88b6226706aa654f9845fea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/606ddc034ae0439dc88b6226706aa654f9845fea..pull/511377/head))
Merge: [`8d08e69422da3e84e8fabf93116cda57bd4a0e40`](https://github.com/NixOS/nixpkgs/commit/8d08e69422da3e84e8fabf93116cda57bd4a0e40)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/24629909160

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- quickemu
- quickgui
- quickgui.debug
- quickgui.pubcache
- zsync

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- quickemu
- zsync

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- zsync

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- zsync
