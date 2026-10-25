From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-util-linux: 0.0.1-unstable-2026-09-01 -> 0.0.1-unstable-2026-09-24
Date: Sun, 25 Oct 2026 05:37:46 +0000
Message-ID: <520065.c6393992780@nixpkgs.nixlore.dev>
In-Reply-To: <520065@nixpkgs.nixlore.dev>
References: <520065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520065#issuecomment-6393992780
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 520065`
Commit: [`eed0c694bf27af276094ca88bbb80e798240b721`](https://github.com/NixOS/nixpkgs/commit/eed0c694bf27af276094ca88bbb80e798240b721) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eed0c694bf27af276094ca88bbb80e798240b721..pull/520065/head))
Merge: [`29a0a712d37437d84f7e649113a6fb9dd19d6412`](https://github.com/NixOS/nixpkgs/commit/29a0a712d37437d84f7e649113a6fb9dd19d6412)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40165889844/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94s9q95mviqc52gnxkwvwqn1ssl2wzrw-uutils-util-linux-0.0.1-unstable-2026-09-24
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/biqpm46bmrg5kr1fv7zjvvjsi5w7isfa-uutils-util-linux-0.0.1-unstable-2026-09-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-util-linux

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-util-linux
