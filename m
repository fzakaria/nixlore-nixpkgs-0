From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cypress: 14.5.4 -> 15.3.0
Date: Tue, 07 Oct 2025 00:16:57 +0000
Message-ID: <449289.c3374709913@nixpkgs.nixlore.dev>
In-Reply-To: <449289@nixpkgs.nixlore.dev>
References: <449289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449289#issuecomment-3374709913
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449289`
Commit: [`a7c591108b32acfb2fb541fb58a1129eb346baaa`](https://github.com/NixOS/nixpkgs/commit/a7c591108b32acfb2fb541fb58a1129eb346baaa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7c591108b32acfb2fb541fb58a1129eb346baaa..pull/449289/head))
Merge: [`4ebc5c3d6cbb151a339bb4a3589c51ad9db5f4d3`](https://github.com/NixOS/nixpkgs/commit/4ebc5c3d6cbb151a339bb4a3589c51ad9db5f4d3)

Logs: https://github.com/jonhermansen/nixpkgs-review-gha/actions/runs/18297920514

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449289-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/z661hprq7sly4scli5w3m9sik7qcgad0-cypress-15.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449289-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/12vwyf8w3mw0bx8z04q7l40h3gmbdwwz-cypress-15.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449289-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/mp8y2gqiazf3cgqbgvqf224mva2fznlm-cypress-15.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449289-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://jonhermansen.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  jonhermansen.cachix.org-1:SmAT0g8cixKmyT14Ay9aV8bPDKO6kjn35R1jRMWilKo=
  ' \
  /nix/store/xjyykcyqyhbncg6jy5sj6na11dfagk69-cypress-15.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cypress

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cypress
