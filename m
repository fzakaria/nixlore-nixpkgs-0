From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite: 0-unstable-2026-10-05 -> 0-unstable-2026-10-17
Date: Tue, 20 Oct 2026 00:25:15 +0000
Message-ID: <575335.c6280370479@nixpkgs.nixlore.dev>
In-Reply-To: <575335@nixpkgs.nixlore.dev>
References: <575335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575335#issuecomment-6280370479
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575335`
Commit: [`6a6874f813a365780fa3f1aa8cfc7070ae1f91e1`](https://github.com/NixOS/nixpkgs/commit/6a6874f813a365780fa3f1aa8cfc7070ae1f91e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a6874f813a365780fa3f1aa8cfc7070ae1f91e1..pull/575335/head))
Merge: [`6c7eeea38bc38446cb791c100ba6505c352455d1`](https://github.com/NixOS/nixpkgs/commit/6c7eeea38bc38446cb791c100ba6505c352455d1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39342239353/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akpz3qsjslr56vmq788rwaakjcjar4bw-graphite-0-unstable-2026-10-17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pjf2j5wrr2fhy4nygsqxlfgjzf5irbl6-graphite-0-unstable-2026-10-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- graphite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- graphite

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
