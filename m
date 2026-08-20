From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rclone-ui: 3.5.4 -> 3.7.2
Date: Thu, 20 Aug 2026 17:21:32 +0000
Message-ID: <554737.c5359337465@nixpkgs.nixlore.dev>
In-Reply-To: <554737@nixpkgs.nixlore.dev>
References: <554737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554737#issuecomment-5359337465
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result for [#554737](https://github.com/NixOS/nixpkgs/pull/554737)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b38d73c`](https://github.com/Defelo/nixpkgs-review-gha/commit/b38d73c4d81c470e3a08c805a2fc8bfc145c6257))

Command: `nixpkgs-review pr 554737`
Commit: [`449bf3e2573014d422474f6b1e8a65592cf421c5`](https://github.com/NixOS/nixpkgs/commit/449bf3e2573014d422474f6b1e8a65592cf421c5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/449bf3e2573014d422474f6b1e8a65592cf421c5..pull/554737/head))
Merge: [`0258f4f99b3cc91080993033c8948e16a9b3a6db`](https://github.com/NixOS/nixpkgs/commit/0258f4f99b3cc91080993033c8948e16a9b3a6db)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/32393774240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/gczzcr7245wkq4d7j70ldakf1s47a250-rclone-ui-3.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/p9mj1vrzyliwk85n8h3d057bgvlk7zy6-rclone-ui-3.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rclone-ui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rclone-ui
