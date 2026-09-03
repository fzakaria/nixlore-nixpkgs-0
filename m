From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: 2025.6.1 -> 2026.8.1
Date: Thu, 03 Sep 2026 12:59:49 +0000
Message-ID: <548416.c5526162224@nixpkgs.nixlore.dev>
In-Reply-To: <548416@nixpkgs.nixlore.dev>
References: <548416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548416#issuecomment-5526162224
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#548416](https://github.com/NixOS/nixpkgs/pull/548416)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 548416`
Commit: [`1aa79e434acd7f62f2d2262c9919c830ff8dbff6`](https://github.com/NixOS/nixpkgs/commit/1aa79e434acd7f62f2d2262c9919c830ff8dbff6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1aa79e434acd7f62f2d2262c9919c830ff8dbff6..pull/548416/head))
Merge: [`63a453656b08f49ca5466d2c06972f2f9592dbd3`](https://github.com/NixOS/nixpkgs/commit/63a453656b08f49ca5466d2c06972f2f9592dbd3)

Logs: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33753430951/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/hcvq30hvg5yawswd7w5wsv72zdda5kp6-yaak-2026.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://builds.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    builds.cachix.org-1:628RFN/JZH6b09pwud65gIAvYg9oGIEGIqNPy8cDRU4=
  ' \
  /nix/store/qc4ayb031v2knyk4f1dllfhfk7d42mf7-yaak-2026.7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- yaak

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- yaak

Error log: https://github.com/ShowhyT/nixpkgs-review-gha/actions/runs/33753430951/job/100642146291#step:6:3805
