From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosage-tracker: 2.1.8 -> 2.1.9
Date: Thu, 22 Oct 2026 08:23:09 +0000
Message-ID: <568332.c6336222017@nixpkgs.nixlore.dev>
In-Reply-To: <568332@nixpkgs.nixlore.dev>
References: <568332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568332#issuecomment-6336222017
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568332`
Commit: [`80843f507f1b2e11cb0f1ad94b926a4c89769df6`](https://github.com/NixOS/nixpkgs/commit/80843f507f1b2e11cb0f1ad94b926a4c89769df6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80843f507f1b2e11cb0f1ad94b926a4c89769df6..pull/568332/head))
Merge: [`8537f6946f3d66220f23bb3e843389cc4f1adbfc`](https://github.com/NixOS/nixpkgs/commit/8537f6946f3d66220f23bb3e843389cc4f1adbfc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39656369318/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bai7xjxyrdqbhv00va1i7ncyr96ailga-dosage-2.1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pw2kyrlk7lsyqkdk3fqxk8r8ajih294j-dosage-2.1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dosage-tracker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dosage-tracker

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
