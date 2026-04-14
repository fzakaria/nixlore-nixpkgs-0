From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh-stack: init at 0.0.1
Date: Tue, 14 Apr 2026 13:57:04 +0000
Message-ID: <509819.c4244448727@nixpkgs.nixlore.dev>
In-Reply-To: <509819@nixpkgs.nixlore.dev>
References: <509819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509819#issuecomment-4244448727
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509819`
Commit: [`7ed0e6a1aaeed6c9407dd533a4aabb6b521ec464`](https://github.com/NixOS/nixpkgs/commit/7ed0e6a1aaeed6c9407dd533a4aabb6b521ec464) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ed0e6a1aaeed6c9407dd533a4aabb6b521ec464..pull/509819/head))
Merge: [`72e95fc13753e3e01bdc14aab907e33fab087899`](https://github.com/NixOS/nixpkgs/commit/72e95fc13753e3e01bdc14aab907e33fab087899)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/24402697886

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509819-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/2dpklzpddgkz3zarg7j238hlffd6kqan-gh-stack-0.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509819-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/niczmd5q0b2hjsp2a5vj63hy9hvqpvy6-gh-stack-0.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509819-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/fj061vyiaab3vl5kdcah9ala0m04wq67-gh-stack-0.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509819-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/rw1gfvp1swr48hf5q12pwdg9wc53rm6g-gh-stack-0.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gh-stack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gh-stack

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gh-stack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gh-stack
