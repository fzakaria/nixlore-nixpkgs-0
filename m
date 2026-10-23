From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncterm: 1.6 -> 1.9
Date: Fri, 23 Oct 2026 10:59:17 +0000
Message-ID: <553436.c6363344148@nixpkgs.nixlore.dev>
In-Reply-To: <553436@nixpkgs.nixlore.dev>
References: <553436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553436#issuecomment-6363344148
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 553436`
Commit: [`0afcc2cec677f968249c27ef6ee0b796b6b9e0bb`](https://github.com/NixOS/nixpkgs/commit/0afcc2cec677f968249c27ef6ee0b796b6b9e0bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0afcc2cec677f968249c27ef6ee0b796b6b9e0bb..pull/553436/head))
Merge: [`0f13c420067261cfa0d62655cf62d5aad4caf4d1`](https://github.com/NixOS/nixpkgs/commit/0f13c420067261cfa0d62655cf62d5aad4caf4d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39939744280/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2l1xcrw2d3h6741pyx57i8rh8jzzakz-syncterm-1.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- syncterm

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
