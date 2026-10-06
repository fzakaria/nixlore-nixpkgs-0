From: "PandapipBot" <PandapipBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Tue, 06 Oct 2026 18:26:16 +0000
Message-ID: <432526.c6022780870@nixpkgs.nixlore.dev>
In-Reply-To: <432526@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#issuecomment-6022780870
X-GitHub-Login: PandapipBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 432526`
Commit: [`278f86c66b5a703c53afb3544791ed40f511b4d4`](https://github.com/NixOS/nixpkgs/commit/278f86c66b5a703c53afb3544791ed40f511b4d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/278f86c66b5a703c53afb3544791ed40f511b4d4..pull/432526/head))
Merge: [`7e0623aa399ffe0fadd6fc9fcfd1fe37f7d123b3`](https://github.com/NixOS/nixpkgs/commit/7e0623aa399ffe0fadd6fc9fcfd1fe37f7d123b3)

Logs: https://github.com/PandapipBot/nixpkgs-review-gha/actions/runs/37509901135/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/g83lyhv1yanwb8mjsvh688abbwxh2ymg-sdformat-16.1.0 \
  /nix/store/3rxl33krb2k9abkzz0m59dsksqicbms8-sdformat-16.1.0-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://pandapipbot.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    pandapipbot.cachix.org-1:KoP8jkkE4Imi5PWXZMCqLgbp++61etXQItI4bcZVBNo=
  ' \
  /nix/store/2qm7jc22prwaiw0bgkjlvn2azqj41v3m-sdformat-16.1.0-debug \
  /nix/store/pv5pg5ibaznd2mb15zgkhqphzghsqbx3-sdformat-16.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sdformat

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sdformat

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
