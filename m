From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin-desktop: 0.2.3 -> 0.2.4
Date: Tue, 02 Dec 2025 15:57:36 +0000
Message-ID: <467071.c3602757853@nixpkgs.nixlore.dev>
In-Reply-To: <467071@nixpkgs.nixlore.dev>
References: <467071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467071#issuecomment-3602757853
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467071`
Commit: [`603ac377cc1cbddf2f2b8f7e117b7d55defbf75f`](https://github.com/NixOS/nixpkgs/commit/603ac377cc1cbddf2f2b8f7e117b7d55defbf75f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/603ac377cc1cbddf2f2b8f7e117b7d55defbf75f..pull/467071/head))
Merge: [`f3e9b52889e5f68f8ad1751eaef2b0db194a17b1`](https://github.com/NixOS/nixpkgs/commit/f3e9b52889e5f68f8ad1751eaef2b0db194a17b1)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/19854374933

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467071-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/fwvxqjkvyqrf8g0rdislh090lklygjyh-atuin-desktop-0.2.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467071-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7r7jzxm3h1y3593jyrwxa27f7l4ipz8q-atuin-desktop-0.2.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467071-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5jd7r158iir3a2zk2k616qgxklsx016h-atuin-desktop-0.2.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467071-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5q9rczaz517r2m2lv38af251r8ca74s2-atuin-desktop-0.2.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- atuin-desktop
