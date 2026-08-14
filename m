From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.27.0 -> 2.28.2
Date: Fri, 14 Aug 2026 20:48:09 +0000
Message-ID: <552742.c5298027955@nixpkgs.nixlore.dev>
In-Reply-To: <552742@nixpkgs.nixlore.dev>
References: <552742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552742#issuecomment-5298027955
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#552742](https://github.com/NixOS/nixpkgs/pull/552742)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0c3b2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/0c3b2c34e40b9c6d98791e1667b4b7d90a63cd79))

Command: `nixpkgs-review pr 552742`
Commit: [`41ffc01d3fe6016fa82c2fc4bf7cf7022c0d2f94`](https://github.com/NixOS/nixpkgs/commit/41ffc01d3fe6016fa82c2fc4bf7cf7022c0d2f94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41ffc01d3fe6016fa82c2fc4bf7cf7022c0d2f94..pull/552742/head))
Merge: [`f7d18089c2ba140d057a58272e35b91e8bfbadbe`](https://github.com/NixOS/nixpkgs/commit/f7d18089c2ba140d057a58272e35b91e8bfbadbe)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/31838771118/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/0daqa5fk9zwhkd2fmiwz4i13jmlgihmk-zennotes-desktop-2.28.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/8yjnvwbc0jizywmdhqpksflcpvww3085-zennotes-desktop-2.28.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/7rgiy9mbx1p4msicdc1n0sc4xhr4sxj6-zennotes-desktop-2.28.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zennotes-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- zennotes-desktop
