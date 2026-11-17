From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minuspod: 2.101.11 -> 2.102.25
Date: Tue, 17 Nov 2026 14:35:20 +0000
Message-ID: <589336.c6951102434@nixpkgs.nixlore.dev>
In-Reply-To: <589336@nixpkgs.nixlore.dev>
References: <589336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589336#issuecomment-6951102434
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 589336`
Commit: [`7aef22991aa0baff10e861a8bd5418edbee761d2`](https://github.com/NixOS/nixpkgs/commit/7aef22991aa0baff10e861a8bd5418edbee761d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7aef22991aa0baff10e861a8bd5418edbee761d2..pull/589336/head))
Merge: [`af0413bb17f84b3c4e23d17d4eef499f68af3b46`](https://github.com/NixOS/nixpkgs/commit/af0413bb17f84b3c4e23d17d4eef499f68af3b46)

Triggered by @tlvince (323761)
Logs: https://github.com/tlvince/nixpkgs-review-gha/actions/runs/44104179438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/rv10icqf8f4p9d084gz5i0kba245whly-minuspod-2.102.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tlvince-nixos-config.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tlvince-nixos-config.cachix.org-1:PYVWI+uNlq7mSJxFSPDkkCEtaeQeF4WvjtQKa53ZOyM=
  ' \
  /nix/store/rbwnkm6wgqncnxvdxp9amc3mywfl4z2a-minuspod-2.102.6
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- minuspod

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- minuspod
