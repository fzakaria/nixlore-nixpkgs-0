From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rabbitmqadmin-ng: 2.33.0 -> 2.35.0
Date: Fri, 23 Oct 2026 05:25:35 +0000
Message-ID: <557154.c6358089207@nixpkgs.nixlore.dev>
In-Reply-To: <557154@nixpkgs.nixlore.dev>
References: <557154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557154#issuecomment-6358089207
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557154`
Commit: [`364cec44518903ce330bede78aa17027156b6232`](https://github.com/NixOS/nixpkgs/commit/364cec44518903ce330bede78aa17027156b6232) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/364cec44518903ce330bede78aa17027156b6232..pull/557154/head))
Merge: [`a13e7b3d31a55dd04e06ef2b077239d2544e159f`](https://github.com/NixOS/nixpkgs/commit/a13e7b3d31a55dd04e06ef2b077239d2544e159f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39905083516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cw6v7msrphxb8qpg5vrlf1py1cf00p1v-rabbitmqadmin-ng-2.35.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjfr2qcqaj0lbycg77pdjd0zyl9qpgvg-rabbitmqadmin-ng-2.35.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y913m57n9zjrxpmagiv7mcvx1ydl679s-rabbitmqadmin-ng-2.35.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rabbitmqadmin-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rabbitmqadmin-ng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rabbitmqadmin-ng
