From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] atuin-desktop: init at 0.1.3
Date: Tue, 07 Oct 2025 14:31:40 +0000
Message-ID: <448901.c3377181243@nixpkgs.nixlore.dev>
In-Reply-To: <448901@nixpkgs.nixlore.dev>
References: <448901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448901#issuecomment-3377181243
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 448901`
Commit: [`62744ea87574ddcd925c6d8cd435af1e51f70f6e`](https://github.com/NixOS/nixpkgs/commit/62744ea87574ddcd925c6d8cd435af1e51f70f6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62744ea87574ddcd925c6d8cd435af1e51f70f6e..pull/448901/head))
Merge: [`1eb78b2ff8018d39e25a238d3bcdd3a9217b1d2c`](https://github.com/NixOS/nixpkgs/commit/1eb78b2ff8018d39e25a238d3bcdd3a9217b1d2c)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18315374781

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/qyibkd47n87lyaq5cqjqcgpsm772dhby-atuin-desktop-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-448901-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/95sa9fnivwzq833z2068dgmw0nfrnaxa-atuin-desktop-0.1.3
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
