From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undock: init at 0.10.0
Date: Fri, 28 Nov 2025 08:47:41 +0000
Message-ID: <465564.c3588408854@nixpkgs.nixlore.dev>
In-Reply-To: <465564@nixpkgs.nixlore.dev>
References: <465564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465564#issuecomment-3588408854
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465564`
Commit: [`1f80447ba5a1473d8dd6442bc135f70bd93af620`](https://github.com/NixOS/nixpkgs/commit/1f80447ba5a1473d8dd6442bc135f70bd93af620) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f80447ba5a1473d8dd6442bc135f70bd93af620..pull/465564/head))
Merge: [`66bcee129e3efd63d169d905e9e22acf8ee45cd0`](https://github.com/NixOS/nixpkgs/commit/66bcee129e3efd63d169d905e9e22acf8ee45cd0)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19758385491

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465564-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/30a3rbzza3r3nnjlbg3x4whbpwim8zil-undock-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465564-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/nqfdppdks9phy94n6jwj5kdxa6qyri4j-undock-0.10.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465564-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/rj5ds9xs8abzdinsiijarwb7p09w9n0v-undock-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465564-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/krx8n423rrwy8c5s5h3lg9zvw3vzva3h-undock-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- undock

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- undock

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- undock

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- undock
