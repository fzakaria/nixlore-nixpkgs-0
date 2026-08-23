From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.35.0 -> 2.36.0
Date: Sun, 23 Aug 2026 08:06:36 +0000
Message-ID: <555583.c5384977123@nixpkgs.nixlore.dev>
In-Reply-To: <555583@nixpkgs.nixlore.dev>
References: <555583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555583#issuecomment-5384977123
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#555583](https://github.com/NixOS/nixpkgs/pull/555583)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 555583`
Commit: [`d3aefe5bc995852a8137a8ba04ba615068270a28`](https://github.com/NixOS/nixpkgs/commit/d3aefe5bc995852a8137a8ba04ba615068270a28) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d3aefe5bc995852a8137a8ba04ba615068270a28..pull/555583/head))
Merge: [`44539f339dff7096206668e71c614411487b43d4`](https://github.com/NixOS/nixpkgs/commit/44539f339dff7096206668e71c614411487b43d4)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32627105380/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/bi2i2iwdqyk3aglj44xh6j0czncdl6vx-zennotes-desktop-2.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/bp4k3q952qkvj27jzcg3khsncz3m12nh-zennotes-desktop-2.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/5lg58h78pvq6ga19h6lm3qzj4jcx8s9w-zennotes-desktop-2.36.0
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
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- zennotes-desktop
