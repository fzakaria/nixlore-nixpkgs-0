From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] civicrm: 6.20.0 -> 6.20.1
Date: Thu, 26 Nov 2026 03:50:37 +0000
Message-ID: <592851.c7182071252@nixpkgs.nixlore.dev>
In-Reply-To: <592851@nixpkgs.nixlore.dev>
References: <592851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592851#issuecomment-7182071252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592851`
Commit: [`dfb5405ee71b461d0e8d3edcfb135e35e67c11c0`](https://github.com/NixOS/nixpkgs/commit/dfb5405ee71b461d0e8d3edcfb135e35e67c11c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfb5405ee71b461d0e8d3edcfb135e35e67c11c0..pull/592851/head))
Merge: [`0a1b46a1a5286ab961034cbe34ac4242c17f4f36`](https://github.com/NixOS/nixpkgs/commit/0a1b46a1a5286ab961034cbe34ac4242c17f4f36)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45750107815/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s51168ccph9kxn0lybkr7v4ax61h67vr-civicrm-core-6.20.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/carzfvnjdwks34svfr4i8qsxb5jvjd1c-civicrm-core-6.20.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx3n336qh091amqx4p19iv8i4dbmq851-civicrm-core-6.20.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- civicrm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- civicrm
