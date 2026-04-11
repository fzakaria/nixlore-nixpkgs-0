From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonoscli: init at 0.1.0
Date: Sat, 11 Apr 2026 14:54:56 +0000
Message-ID: <508651.c4229623373@nixpkgs.nixlore.dev>
In-Reply-To: <508651@nixpkgs.nixlore.dev>
References: <508651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508651#issuecomment-4229623373
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508651`
Commit: [`6af1f4bd4a375d74c19d5d74c0b8c1298f84cd69`](https://github.com/NixOS/nixpkgs/commit/6af1f4bd4a375d74c19d5d74c0b8c1298f84cd69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6af1f4bd4a375d74c19d5d74c0b8c1298f84cd69..pull/508651/head))
Merge: [`27d4960039f09775f40c015326bee7b16ea1858a`](https://github.com/NixOS/nixpkgs/commit/27d4960039f09775f40c015326bee7b16ea1858a)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/24284893224

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508651-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/0hd0j3a3dnah4a28ywdddwqgf529cc97-sonoscli-0.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508651-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/zd90n8ls47sqb798ybjhy156vj0jlrkq-sonoscli-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508651-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/vcvir9lfd0wrkn42b9jxl6dpmn2jb663-sonoscli-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508651-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/mwcvlk84ffmmcp6sip39x0zix2j50vcm-sonoscli-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sonoscli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sonoscli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sonoscli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sonoscli
