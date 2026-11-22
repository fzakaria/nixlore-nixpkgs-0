From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fvwm3: 1.1.0 -> 1.1.5
Date: Sun, 22 Nov 2026 22:50:38 +0000
Message-ID: <591476.c7087120328@nixpkgs.nixlore.dev>
In-Reply-To: <591476@nixpkgs.nixlore.dev>
References: <591476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591476#issuecomment-7087120328
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 591476`
Commit: [`22a33c6ae2db7ee472fb7a67d7ed67128fcbfd7c`](https://github.com/NixOS/nixpkgs/commit/22a33c6ae2db7ee472fb7a67d7ed67128fcbfd7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22a33c6ae2db7ee472fb7a67d7ed67128fcbfd7c..pull/591476/head))
Merge: [`db34da91330cef395396517f6e21b22f8e0d2e57`](https://github.com/NixOS/nixpkgs/commit/db34da91330cef395396517f6e21b22f8e0d2e57)

Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/45079495321/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/q696bvkgw2dkiv8i7hgpfiac9ln8fpdv-fvwm3-1.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/mq2fi38yr9f08i94p8kfpqa4x2ch0yn7-fvwm3-1.1.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
  ' \
  /nix/store/n60c2f8srq3hrn9fxbzpn09nkqz2rr8v-fvwm3-1.1.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fvwm3

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fvwm3

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- fvwm3
