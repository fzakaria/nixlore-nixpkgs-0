From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texturepacker: 8.2.0 -> 9.0.0
Date: Fri, 23 Oct 2026 02:57:48 +0000
Message-ID: <558966.c6356294419@nixpkgs.nixlore.dev>
In-Reply-To: <558966@nixpkgs.nixlore.dev>
References: <558966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558966#issuecomment-6356294419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558966`
Commit: [`5ab3307325ed0ce07f21842f6d9e104028cca9d1`](https://github.com/NixOS/nixpkgs/commit/5ab3307325ed0ce07f21842f6d9e104028cca9d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ab3307325ed0ce07f21842f6d9e104028cca9d1..pull/558966/head))
Merge: [`da48a525e80b5d67ed1d5983bc3e44c19651463f`](https://github.com/NixOS/nixpkgs/commit/da48a525e80b5d67ed1d5983bc3e44c19651463f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39892135812/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7042vzyxlga4g7878lxvfqybs6x6ia6c-texturepacker-8.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- texturepacker

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
