From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: fix build issue
Date: Fri, 28 Aug 2026 09:34:53 +0000
Message-ID: <557155.c5450907270@nixpkgs.nixlore.dev>
In-Reply-To: <557155@nixpkgs.nixlore.dev>
References: <557155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557155#issuecomment-5450907270
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#557155](https://github.com/NixOS/nixpkgs/pull/557155)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85088ce`](https://github.com/Defelo/nixpkgs-review-gha/commit/85088ce477ac92e020bcea5afa8c87d5b891da96))

Command: `nixpkgs-review pr 557155`
Commit: [`6cf9465b65ee6e9a9015394a932d142f88cb72b9`](https://github.com/NixOS/nixpkgs/commit/6cf9465b65ee6e9a9015394a932d142f88cb72b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6cf9465b65ee6e9a9015394a932d142f88cb72b9..pull/557155/head))
Merge: [`7f0b54b06c88be659c5c45db27d8f24582c07f2d`](https://github.com/NixOS/nixpkgs/commit/7f0b54b06c88be659c5c45db27d8f24582c07f2d)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33158996470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/088270ibmrxkjxrkzsjg9w759g59s7sn-font-manager-0.9.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/18blf7ih1wimyn7i7gay05jv93j0x8jn-font-manager-0.9.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- font-manager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- font-manager
