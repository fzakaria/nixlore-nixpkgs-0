From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-10-27 -> 3.7.0-unstable-2026-11-20
Date: Wed, 11 Nov 2026 13:56:28 +0000
Message-ID: <584983.c6797753878@nixpkgs.nixlore.dev>
In-Reply-To: <584983@nixpkgs.nixlore.dev>
References: <584983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584983#issuecomment-6797753878
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584983`
Commit: [`c4de5d066f209f3a778becf7d50ee12e3ab48ca0`](https://github.com/NixOS/nixpkgs/commit/c4de5d066f209f3a778becf7d50ee12e3ab48ca0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4de5d066f209f3a778becf7d50ee12e3ab48ca0..pull/584983/head))
Merge: [`cf56fc7f91830011244a287a297458059775addf`](https://github.com/NixOS/nixpkgs/commit/cf56fc7f91830011244a287a297458059775addf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43030435740/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjl29gaf6dnr990ijqw1cyg2hnfkmbjh-musescore-evolution-3.7.0-unstable-2026-11-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dqp0qw55lw7whralhbnnp88jmsylxk9j-musescore-evolution-3.7.0-unstable-2026-11-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- musescore-evolution

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- musescore-evolution

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- musescore-evolution
