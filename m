From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] picocrypt-ng: 2.09 -> 2.18
Date: Wed, 08 Jul 2026 17:49:02 +0000
Message-ID: <537218.c4917625151@nixpkgs.nixlore.dev>
In-Reply-To: <537218@nixpkgs.nixlore.dev>
References: <537218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537218#issuecomment-4917625151
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 537218`
Commit: [`548dc51bd0e03f4310027b66700ce91c847f79ca`](https://github.com/NixOS/nixpkgs/commit/548dc51bd0e03f4310027b66700ce91c847f79ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/548dc51bd0e03f4310027b66700ce91c847f79ca..pull/537218/head))
Merge: [`78b0267b55789ee81782732d788fecd0f5c6867f`](https://github.com/NixOS/nixpkgs/commit/78b0267b55789ee81782732d788fecd0f5c6867f)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/28963552163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w8pa71i86fcy2pp1rb10ysjgd7pz15xv-picocrypt-ng-2.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/id21agy7233p6hcq5w3r1cg8cr4sglbh-picocrypt-ng-2.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a62dxy6xawhci7h0ym92k4k5jmf0x8la-picocrypt-ng-2.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- picocrypt-ng

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- picocrypt-ng

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- picocrypt-ng
