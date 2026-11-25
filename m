From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvtop: 3.3.2 -> 3.4.0, merge nvtopPackages into a single package
Date: Wed, 25 Nov 2026 04:37:36 +0000
Message-ID: <586196.c7153016139@nixpkgs.nixlore.dev>
In-Reply-To: <586196@nixpkgs.nixlore.dev>
References: <586196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586196#issuecomment-7153016139
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 586196`
Commit: [`e68a805dcf045e30c4f84cb2e1fd5d2b5cad3421`](https://github.com/NixOS/nixpkgs/commit/e68a805dcf045e30c4f84cb2e1fd5d2b5cad3421) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e68a805dcf045e30c4f84cb2e1fd5d2b5cad3421..pull/586196/head))
Merge: [`f724e033c8d7e19a983b885eb7bb6b4bb0ed5602`](https://github.com/NixOS/nixpkgs/commit/f724e033c8d7e19a983b885eb7bb6b4bb0ed5602)

Triggered by @anthonyroussel (220084)
Logs: https://github.com/anthonyroussel/nixpkgs-review-gha/actions/runs/45547459059/attempts/1

---
### `x86_64-linux`
:fast_forward: 11 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.amd
- nvtopPackages.enflame
- nvtopPackages.full
- nvtopPackages.intel
- nvtopPackages.metax
- nvtopPackages.msm
- nvtopPackages.nvidia
- nvtopPackages.panfrost
- nvtopPackages.panthor
- nvtopPackages.rockchip
- nvtopPackages.v3d
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nvtop
- nixpkgs-manual

---
### `aarch64-linux`
:fast_forward: 11 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.amd
- nvtopPackages.enflame
- nvtopPackages.full
- nvtopPackages.intel
- nvtopPackages.metax
- nvtopPackages.msm
- nvtopPackages.nvidia
- nvtopPackages.panfrost
- nvtopPackages.panthor
- nvtopPackages.rockchip
- nvtopPackages.v3d
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- nvtop
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 2 packages present in ofBorgs evaluation, but not found in the checkout:

- nvtopPackages.apple
- nvtopPackages.full
:white_check_mark: 2 packages built:

- nixpkgs-manual
- nvtop
