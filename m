From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix prelude builtins warnings
Date: Thu, 23 Apr 2026 21:10:18 +0000
Message-ID: <512909.c4308123395@nixpkgs.nixlore.dev>
In-Reply-To: <512909@nixpkgs.nixlore.dev>
References: <512909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512909#issuecomment-4308123395
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512909`
Commit: [`9dcea4228ba43d46170169264e3dfdbb02083149`](https://github.com/NixOS/nixpkgs/commit/9dcea4228ba43d46170169264e3dfdbb02083149) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dcea4228ba43d46170169264e3dfdbb02083149..pull/512909/head))
Merge: [`cd8cf725ac4e144cb02022280dcbfa7517b17499`](https://github.com/NixOS/nixpkgs/commit/cd8cf725ac4e144cb02022280dcbfa7517b17499)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/24858497288

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 4 packages built:

- extra-container
- nixos-container
- nixpkgs-manual
- tests.lib-tests

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- tests.lib-tests
