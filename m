From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] liboprf: don't install static libraries
Date: Mon, 08 Dec 2025 09:17:14 +0000
Message-ID: <468918.c3625859104@nixpkgs.nixlore.dev>
In-Reply-To: <468918@nixpkgs.nixlore.dev>
References: <468918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468918#issuecomment-3625859104
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468918`
Commit: [`439e772bd2efb571451bddda866eafeb6c2e157a`](https://github.com/NixOS/nixpkgs/commit/439e772bd2efb571451bddda866eafeb6c2e157a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/439e772bd2efb571451bddda866eafeb6c2e157a..pull/468918/head))
Merge: [`efd200936ac0d1f0a38d7fbde801c2ffe2f69825`](https://github.com/NixOS/nixpkgs/commit/efd200936ac0d1f0a38d7fbde801c2ffe2f69825)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20022574901

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- libopaque
- liboprf
- pwdsphinx
- pwdsphinx.dist
- python312Packages.opaque
- python312Packages.opaque.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python313Packages.opaque
- python313Packages.opaque.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- libopaque
- liboprf
- pwdsphinx
- pwdsphinx.dist
- python312Packages.opaque
- python312Packages.opaque.dist
- python312Packages.pyoprf
- python312Packages.pyoprf.dist
- python313Packages.opaque
- python313Packages.opaque.dist
- python313Packages.pyoprf
- python313Packages.pyoprf.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- libopaque
- liboprf
- python312Packages.opaque
- python312Packages.opaque.dist
- python313Packages.opaque
- python313Packages.opaque.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- libopaque
- liboprf
- python312Packages.opaque
- python312Packages.opaque.dist
- python313Packages.opaque
- python313Packages.opaque.dist
