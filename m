From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebuilderd: 0.25.0 -> 0.27.0
Date: Thu, 11 Jun 2026 18:03:07 +0000
Message-ID: <515100.r4479297389@nixpkgs.nixlore.dev>
In-Reply-To: <515100@nixpkgs.nixlore.dev>
References: <515100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515100#pullrequestreview-4479297389
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Built and tested on `x86_64-linux` & `x86_64-darwin`. LGTM now.

nixpkgs-review
## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515100`
Commit: [`03f4820c62802998527881846d5d850c93858932`](https://github.com/NixOS/nixpkgs/commit/03f4820c62802998527881846d5d850c93858932) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03f4820c62802998527881846d5d850c93858932..pull/515100/head))
Merge: [`b8e94b4acf8ec5da24132e0c7574cdd217588e3a`](https://github.com/NixOS/nixpkgs/commit/b8e94b4acf8ec5da24132e0c7574cdd217588e3a)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/27365654730

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rebuilderd

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rebuilderd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rebuilderd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixpkgs-manual
- rebuilderd

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
