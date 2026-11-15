From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corteza: 2024.9.10 -> 2026.9.0
Date: Sun, 15 Nov 2026 22:48:50 +0000
Message-ID: <588781.c6902676077@nixpkgs.nixlore.dev>
In-Reply-To: <588781@nixpkgs.nixlore.dev>
References: <588781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588781#issuecomment-6902676077
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`e9e0d4e`](https://github.com/Defelo/nixpkgs-review-gha/commit/e9e0d4ed67929fb223fc0f71f06b73495e6ea4d1))

Command: `nixpkgs-review pr 588781 -a corteza.passthru.tests`
Commit: [`0f6966731a997b6cfa84a65c892f9782246d7627`](https://github.com/NixOS/nixpkgs/commit/0f6966731a997b6cfa84a65c892f9782246d7627) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f6966731a997b6cfa84a65c892f9782246d7627..pull/588781/head))
Merge: [`517c4c57cbc18c26f8573c3b44a7d66eb14d146f`](https://github.com/NixOS/nixpkgs/commit/517c4c57cbc18c26f8573c3b44a7d66eb14d146f)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/43769362560/attempts/1

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- corteza
- corteza.passthru.tests.corteza

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- corteza
- corteza.passthru.tests.corteza

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- corteza
