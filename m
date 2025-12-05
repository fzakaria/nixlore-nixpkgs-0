From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: fix cross-build failure by disabling s3-aws-auth
Date: Fri, 05 Dec 2025 21:07:31 +0000
Message-ID: <468205.c3618606219@nixpkgs.nixlore.dev>
In-Reply-To: <468205@nixpkgs.nixlore.dev>
References: <468205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468205#issuecomment-3618606219
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468205`
Commit: [`c927d0e21cc4061d8da80a6de2c4cf5d311be3ae`](https://github.com/NixOS/nixpkgs/commit/c927d0e21cc4061d8da80a6de2c4cf5d311be3ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c927d0e21cc4061d8da80a6de2c4cf5d311be3ae..pull/468205/head))
Merge: [`5b88f3fa2375286e570b2e8bd935d880365e3af7`](https://github.com/NixOS/nixpkgs/commit/5b88f3fa2375286e570b2e8bd935d880365e3af7)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/19974520057

---
### `x86_64-linux`

  :x: 1 package failed to build:

- devenv

  :white_check_mark: 4 packages built:

- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man

---
### `aarch64-linux`

  :x: 1 package failed to build:

- devenv

  :white_check_mark: 4 packages built:

- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- devenv

  :white_check_mark: 4 packages built:

- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- devenv

  :white_check_mark: 4 packages built:

- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
