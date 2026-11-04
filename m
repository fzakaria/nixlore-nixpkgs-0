From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemdgenie: 0.99.0-unstable-2026-07-27 -> 0.99.0-unstable-2026-11-03
Date: Wed, 04 Nov 2026 08:15:11 +0000
Message-ID: <554477.c6626027132@nixpkgs.nixlore.dev>
In-Reply-To: <554477@nixpkgs.nixlore.dev>
References: <554477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554477#issuecomment-6626027132
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554477`
Commit: [`1136c7672e429b4424c8a57ccaca42428e2d8b84`](https://github.com/NixOS/nixpkgs/commit/1136c7672e429b4424c8a57ccaca42428e2d8b84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1136c7672e429b4424c8a57ccaca42428e2d8b84..pull/554477/head))
Merge: [`faf03f984029f5132fe22592649736163b56bffa`](https://github.com/NixOS/nixpkgs/commit/faf03f984029f5132fe22592649736163b56bffa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41797531360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k31zkwz5wlihcbhcdhrb56iaidz8yax5-systemdgenie-0.99.0-unstable-2026-11-03
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9674m4yalzmgxba5sklnfnm1677jf6ri-systemdgenie-0.99.0-unstable-2026-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- systemdgenie

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- systemdgenie
