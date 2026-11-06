From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.scheduler: 3.3.8 -> 3.3.9
Date: Fri, 06 Nov 2026 01:17:57 +0000
Message-ID: <583422.c6674025921@nixpkgs.nixlore.dev>
In-Reply-To: <583422@nixpkgs.nixlore.dev>
References: <583422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583422#issuecomment-6674025921
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583422`
Commit: [`9edcd46f805b705731f1d315047ff79bc9bf8cf3`](https://github.com/NixOS/nixpkgs/commit/9edcd46f805b705731f1d315047ff79bc9bf8cf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9edcd46f805b705731f1d315047ff79bc9bf8cf3..pull/583422/head))
Merge: [`af0ee2c05e3ac1a619b5e3fc59cbc11f6c6b43eb`](https://github.com/NixOS/nixpkgs/commit/af0ee2c05e3ac1a619b5e3fc59cbc11f6c6b43eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42142631938/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1vnji1qzypq6hninqhhi0a34a68l9r44-python3.14-nielsfaber-scheduler-3.3.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zzr5f6ali9n29d9j2fm6fn2g7hqih8i6-python3.14-nielsfaber-scheduler-3.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.scheduler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.scheduler
