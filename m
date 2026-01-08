From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] starship-jj: init at 0.7.0
Date: Thu, 08 Jan 2026 16:55:59 +0000
Message-ID: <466889.c3724775150@nixpkgs.nixlore.dev>
In-Reply-To: <466889@nixpkgs.nixlore.dev>
References: <466889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466889#issuecomment-3724775150
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466889`
Commit: [`69da6d6fec46caad2d1bf6b4c466b08f88f1b9e5`](https://github.com/NixOS/nixpkgs/commit/69da6d6fec46caad2d1bf6b4c466b08f88f1b9e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69da6d6fec46caad2d1bf6b4c466b08f88f1b9e5..pull/466889/head))
Merge: [`76e102a3c388a4f68a01ffbd6964be074867fc76`](https://github.com/NixOS/nixpkgs/commit/76e102a3c388a4f68a01ffbd6964be074867fc76)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/20823869243

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466889-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/1i3jmgplbn4cb5qj4rknyrvy5s3qvr17-starship-jj-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466889-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/wf0nkl3jhi81r0d59x1zjb38hn6ywjj8-starship-jj-0.7.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466889-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/3fi9f8xl233rcjbclrma3bw17mrzb52p-starship-jj-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466889-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/cf2aj3z8gmh2sa08xw7jq2dwhcvdan25-starship-jj-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- starship-jj

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- starship-jj

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- starship-jj

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- starship-jj
