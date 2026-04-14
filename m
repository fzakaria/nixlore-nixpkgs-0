From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] logisim-evolution: 4.0.0 -> 4.1.0
Date: Tue, 14 Apr 2026 14:47:56 +0000
Message-ID: <509952.c4244827283@nixpkgs.nixlore.dev>
In-Reply-To: <509952@nixpkgs.nixlore.dev>
References: <509952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509952#issuecomment-4244827283
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509952`
Commit: [`ed03b88f75296e152f44fd61e8f046c5bdd5621a`](https://github.com/NixOS/nixpkgs/commit/ed03b88f75296e152f44fd61e8f046c5bdd5621a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed03b88f75296e152f44fd61e8f046c5bdd5621a..pull/509952/head))
Merge: [`a531419b2875bec538c70e3b976a939ceab07f82`](https://github.com/NixOS/nixpkgs/commit/a531419b2875bec538c70e3b976a939ceab07f82)

Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/24405625474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509952-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/xx7rv6sbzxvk1m65kknraj1hs42w0jrp-logisim-evolution-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509952-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tom-public:Ud9mMj36/fwUFnytS6klkXzaZKDDVpRU/2Vzx/fo3nE=
  ' \
  /nix/store/b021k89iicgkk9xsgjlb9zfwcnrbv3h0-logisim-evolution-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- logisim-evolution

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- logisim-evolution
