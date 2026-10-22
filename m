From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.emporia_vue: 0.12.4 -> 0.13.0
Date: Thu, 22 Oct 2026 05:28:50 +0000
Message-ID: <573059.c6333494359@nixpkgs.nixlore.dev>
In-Reply-To: <573059@nixpkgs.nixlore.dev>
References: <573059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573059#issuecomment-6333494359
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573059`
Commit: [`21af3bcc093ab5bb1009c8868d577620e3fe167a`](https://github.com/NixOS/nixpkgs/commit/21af3bcc093ab5bb1009c8868d577620e3fe167a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21af3bcc093ab5bb1009c8868d577620e3fe167a..pull/573059/head))
Merge: [`4796c3ebb44f84d68f473f9d7fe08a73399d1f01`](https://github.com/NixOS/nixpkgs/commit/4796c3ebb44f84d68f473f9d7fe08a73399d1f01)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39441761497/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c654ymqp7fn4ja0gxvl4pq257fh5739a-python3.14-magico13-emporia_vue-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wn2xzbl011hp6y68zsf54qhdpv1gl1lj-python3.14-magico13-emporia_vue-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.emporia_vue

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.emporia_vue

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
