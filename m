From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gale: 1.23.1 -> 1.23.2
Date: Sat, 24 Oct 2026 23:17:34 +0000
Message-ID: <578199.c6390783504@nixpkgs.nixlore.dev>
In-Reply-To: <578199@nixpkgs.nixlore.dev>
References: <578199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578199#issuecomment-6390783504
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578199`
Commit: [`3578ef260b79ef4b2af256f1aeb8a4b116752d82`](https://github.com/NixOS/nixpkgs/commit/3578ef260b79ef4b2af256f1aeb8a4b116752d82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3578ef260b79ef4b2af256f1aeb8a4b116752d82..pull/578199/head))
Merge: [`bd2251a8480776c6110059e3635c2e235357b4b7`](https://github.com/NixOS/nixpkgs/commit/bd2251a8480776c6110059e3635c2e235357b4b7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40141069992/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/32w52kcs79ahi19pi033h2v6hl6n80h8-gale-1.23.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87m63ffda413zsy485n76xpr5rb1c5h6-gale-1.23.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gale

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gale
