From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Mon, 29 Jun 2026 09:57:33 +0000
Message-ID: <527886.c4831199531@nixpkgs.nixlore.dev>
In-Reply-To: <527886@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#issuecomment-4831199531
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 527886`
Commit: [`116e5bbb44f57b942c0fa1a36a834e757b472273`](https://github.com/NixOS/nixpkgs/commit/116e5bbb44f57b942c0fa1a36a834e757b472273) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/116e5bbb44f57b942c0fa1a36a834e757b472273..pull/527886/head))
Merge: [`9d6120f3d443cbd811815d0c352f0d4437f93a75`](https://github.com/NixOS/nixpkgs/commit/9d6120f3d443cbd811815d0c352f0d4437f93a75)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/28363302956/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/n8aawrbglpa48sgkfl380rykgwp9ld28-texlyre-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/202fvry3ykxvllbg3078v3gligc5ys8c-texlyre-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/p5gipzh1q7131fz165sm9cz5dixxlr5r-texlyre-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/jfwp7bm7zwy1cnlmyz485yn4jhk5gcvr-texlyre-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- texlyre

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- texlyre

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texlyre

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- texlyre
