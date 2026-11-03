From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] apptainer: move into `pkgs/by-name` and pass configuration attributes directly; singularity: based on `apptainer`
Date: Tue, 03 Nov 2026 00:28:56 +0000
Message-ID: <582485.c6592091381@nixpkgs.nixlore.dev>
In-Reply-To: <582485@nixpkgs.nixlore.dev>
References: <582485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582485#issuecomment-6592091381
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 582485`
Commit: [`8e2a9fef6951a6068d4b475d07c94d242a06c734`](https://github.com/NixOS/nixpkgs/commit/8e2a9fef6951a6068d4b475d07c94d242a06c734) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e2a9fef6951a6068d4b475d07c94d242a06c734..pull/582485/head))
Merge: [`4f52cd6f2cda2fa79cc4d8d69b537ecf577ebcf8`](https://github.com/NixOS/nixpkgs/commit/4f52cd6f2cda2fa79cc4d8d69b537ecf577ebcf8)

Triggered by @ShamrockLee (44064051)
Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/41552055813/attempts/1

---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- singularity
- singularity-overridden-nixos
:white_check_mark: 4 packages built:

- apptainer
- apptainer-overridden-nixos
- nixpkgs-manual
- udocker

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:x: 2 packages failed to build:

- singularity
- singularity-overridden-nixos
:white_check_mark: 4 packages built:

- apptainer
- apptainer-overridden-nixos
- nixpkgs-manual
- udocker
