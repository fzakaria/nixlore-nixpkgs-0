From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webdis: 0.1.23 -> 0.1.25
Date: Sat, 23 May 2026 11:37:50 +0000
Message-ID: <516093.r4350505634@nixpkgs.nixlore.dev>
In-Reply-To: <516093@nixpkgs.nixlore.dev>
References: <516093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516093#pullrequestreview-4350505634
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff: https://github.com/nicolasff/webdis/compare/0.1.23...0.1.24
changelogs:
- https://github.com/nicolasff/webdis/releases/tag/0.1.25
- https://github.com/nicolasff/webdis/releases/tag/0.1.24

Changes LGTM. I don't think all dependencies are de-vendored so there might be some security implications.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516093`
Commit: [`b9a006be612e624290ee4baa2bfb79c43580ad05`](https://github.com/NixOS/nixpkgs/commit/b9a006be612e624290ee4baa2bfb79c43580ad05) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9a006be612e624290ee4baa2bfb79c43580ad05..pull/516093/head))
Merge: [`a97fcd1219601b28cd141f0318b33c03640b697a`](https://github.com/NixOS/nixpkgs/commit/a97fcd1219601b28cd141f0318b33c03640b697a)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/26330878770

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- webdis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- webdis

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- webdis

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- webdis

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
