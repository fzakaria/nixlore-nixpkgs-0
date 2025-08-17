From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprmagnifier: init at unstable-2025-05-16
Date: Sun, 17 Aug 2025 22:14:43 +0000
Message-ID: <434540.c3194686501@nixpkgs.nixlore.dev>
In-Reply-To: <434540@nixpkgs.nixlore.dev>
References: <434540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434540#issuecomment-3194686501
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434540`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17026445801

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434540-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r3jsvzivl50z776nyzw2knhc21n1dans-hyprmagnifier-0.0.1-unstable-2025-05-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434540-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysbc7n97xqjkrvpq20dvdp50qp0nzbq9-hyprmagnifier-0.0.1-unstable-2025-05-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyprmagnifier

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyprmagnifier

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
