From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] furtherance: 1.8.3 -> 25.3.0
Date: Tue, 23 Dec 2025 18:20:02 +0000
Message-ID: <466097.c3687545731@nixpkgs.nixlore.dev>
In-Reply-To: <466097@nixpkgs.nixlore.dev>
References: <466097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466097#issuecomment-3687545731
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466097`
Commit: [`8e4f748779b01426579e08a7d07ba2e03b22d04b`](https://github.com/NixOS/nixpkgs/commit/8e4f748779b01426579e08a7d07ba2e03b22d04b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e4f748779b01426579e08a7d07ba2e03b22d04b..pull/466097/head))
Merge: [`371a7754d3c58aaab288e44fda3c431e3e16b424`](https://github.com/NixOS/nixpkgs/commit/371a7754d3c58aaab288e44fda3c431e3e16b424)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20468070440

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466097-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1zawmkig5q4g8j4pjkfb7iy4ql15iwaz-furtherance-25.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466097-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s39xmzjl92k7sv85sw7v41dna196fzij-furtherance-25.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- furtherance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- furtherance

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
