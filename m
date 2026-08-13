From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc-arm-embedded: 15.2.rel1 -> 15.3.rel1
Date: Thu, 13 Aug 2026 01:11:16 +0000
Message-ID: <550964.c5274708464@nixpkgs.nixlore.dev>
In-Reply-To: <550964@nixpkgs.nixlore.dev>
References: <550964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550964#issuecomment-5274708464
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 550964`
Commit: [`4d29bbcac61bb0bf4a1af35983577b67c03de8f0`](https://github.com/NixOS/nixpkgs/commit/4d29bbcac61bb0bf4a1af35983577b67c03de8f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d29bbcac61bb0bf4a1af35983577b67c03de8f0..pull/550964/head))
Merge: [`5326a5bdb050b5d3aaf0a9a36d7639fd5956b8b1`](https://github.com/NixOS/nixpkgs/commit/5326a5bdb050b5d3aaf0a9a36d7639fd5956b8b1)

Logs: https://github.com/ryand56/nixpkgs-review-gha/actions/runs/31656038501

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 11 packages built:

- gcc-arm-embedded (gcc-arm-embedded-15)
- klipper-firmware
- klipper-flash
- mtkclient
- mtkclient.dist
- nitrokey-pro-firmware
- numworks-epsilon
- opentx
- proxmark3
- qmk
- qmk.dist

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 10 packages built:

- gcc-arm-embedded (gcc-arm-embedded-15)
- klipper-firmware
- klipper-flash
- mtkclient
- mtkclient.dist
- nitrokey-pro-firmware
- opentx
- proxmark3
- qmk
- qmk.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :white_check_mark: 7 packages built:

- gcc-arm-embedded (gcc-arm-embedded-15)
- mtkclient
- mtkclient.dist
- nitrokey-pro-firmware
- proxmark3
- qmk
- qmk.dist
