From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aimssh: init at 0.1.1
Date: Tue, 21 Oct 2025 05:18:51 +0000
Message-ID: <454093.c3424712810@nixpkgs.nixlore.dev>
In-Reply-To: <454093@nixpkgs.nixlore.dev>
References: <454093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454093#issuecomment-3424712810
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454093`
Commit: [`39025a3cc545730f534415d1e82107d90441410a`](https://github.com/NixOS/nixpkgs/commit/39025a3cc545730f534415d1e82107d90441410a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39025a3cc545730f534415d1e82107d90441410a..pull/454093/head))
Merge: [`7d2fff67ba00d6676c29a5ff1dc31c2f47468d12`](https://github.com/NixOS/nixpkgs/commit/7d2fff67ba00d6676c29a5ff1dc31c2f47468d12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18673568299

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454093-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kd7gcgm6zi04vi8g1aa63jzj30wnil15-aimssh-0.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454093-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b6p4svgalwdzllrh9g78nbcyqgkv78f8-aimssh-0.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454093-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5nmygfl7q7j7hslilig8zfj7r2hxf56q-aimssh-0.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454093-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p4djrcspwjm7rx2jq94njlczihnx7s8y-aimssh-0.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- aimssh

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- aimssh

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aimssh

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- aimssh
