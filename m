From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkroot-utils: init at 0.5.3
Date: Wed, 08 Jul 2026 08:09:06 +0000
Message-ID: <536717.c4912707437@nixpkgs.nixlore.dev>
In-Reply-To: <536717@nixpkgs.nixlore.dev>
References: <536717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536717#issuecomment-4912707437
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 536717`
Commit: [`aedcb2b66a0c27b2844ad819c1b1f299181db25d`](https://github.com/NixOS/nixpkgs/commit/aedcb2b66a0c27b2844ad819c1b1f299181db25d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aedcb2b66a0c27b2844ad819c1b1f299181db25d..pull/536717/head))
Merge: [`1844d99740c5eab346fc58ab3d93cf544bcbb69c`](https://github.com/NixOS/nixpkgs/commit/1844d99740c5eab346fc58ab3d93cf544bcbb69c)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/28927379229/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/qln0vmy155f2kvpij9amzvr1gmrxlvn5-mkroot-utils-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/y38znghav0395a4l9knr4j3nyj3ddj68-mkroot-utils-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mkroot-utils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mkroot-utils

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
