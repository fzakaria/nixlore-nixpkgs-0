From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browsers: 0.7.5 -> 1.0.4
Date: Tue, 24 Nov 2026 23:32:30 +0000
Message-ID: <572351.c7147516822@nixpkgs.nixlore.dev>
In-Reply-To: <572351@nixpkgs.nixlore.dev>
References: <572351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572351#issuecomment-7147516822
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 572351`
Commit: [`9372de80668ab65bb9408667d4b7dfff20f88a45`](https://github.com/NixOS/nixpkgs/commit/9372de80668ab65bb9408667d4b7dfff20f88a45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9372de80668ab65bb9408667d4b7dfff20f88a45..pull/572351/head))
Merge: [`9b3b665b89582b1ccd96c68f17e7aa867634a3a8`](https://github.com/NixOS/nixpkgs/commit/9b3b665b89582b1ccd96c68f17e7aa867634a3a8)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/45508544244/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/1w9j1da3xdqwxgkhf0xjgzk2sm6a01gm-browsers-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/k0qyh9z06ynryqqdppwn5qspkzxba78m-browsers-0.8.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/24b4l0y1nfsz62lv4qqz62aivyd2rz60-browsers-0.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- browsers

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- browsers

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- browsers
