From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [nixos 25.11] super-productivity: 16.5.0 -> 16.5.5
Date: Sun, 21 Dec 2025 08:57:31 +0000
Message-ID: <472091.c3678610288@nixpkgs.nixlore.dev>
In-Reply-To: <472091@nixpkgs.nixlore.dev>
References: <472091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472091#issuecomment-3678610288
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472091`
Commit: [`87e0d7f4b4f6f456b96b8c179ab3bc4b8d04e0cf`](https://github.com/NixOS/nixpkgs/commit/87e0d7f4b4f6f456b96b8c179ab3bc4b8d04e0cf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87e0d7f4b4f6f456b96b8c179ab3bc4b8d04e0cf..pull/472091/head))
Merge: [`e2cb2dc66108a47d719461a7fdf68de1fc30133b`](https://github.com/NixOS/nixpkgs/commit/e2cb2dc66108a47d719461a7fdf68de1fc30133b)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/20407324579

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472091-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/rw94pvwwcxj0p6byg5ja02sjisbm2hnh-super-productivity-16.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472091-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/a36lb9py6hzbqm1mdldn92dfsfkcqzhb-super-productivity-16.5.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472091-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/84nib8vrib40qr54wwrq7qsjwg5ybhzc-super-productivity-16.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472091-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:R9ZWo9iGw8E0X6G24R7XLPH0UeE3VZ/WFi2+D0Kmud4=
  ' \
  /nix/store/9fcmc1dpzq86vnaiq2h91ccrdga9xawm-super-productivity-16.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- super-productivity

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- super-productivity
