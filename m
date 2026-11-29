From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: 1.38.2 -> 1.38.3
Date: Sun, 29 Nov 2026 00:23:54 +0000
Message-ID: <594553.c7248084572@nixpkgs.nixlore.dev>
In-Reply-To: <594553@nixpkgs.nixlore.dev>
References: <594553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594553#issuecomment-7248084572
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594553`
Commit: [`288c7ec745bc21b255164b1a30d65ab6baf762c7`](https://github.com/NixOS/nixpkgs/commit/288c7ec745bc21b255164b1a30d65ab6baf762c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/288c7ec745bc21b255164b1a30d65ab6baf762c7..pull/594553/head))
Merge: [`87bf6c3c9439d911a0e376cfda79169c588be2a8`](https://github.com/NixOS/nixpkgs/commit/87bf6c3c9439d911a0e376cfda79169c588be2a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46205847999/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3zmsmas8jirx80ndrmiah4p3wz2q9b2q-coroot-node-agent-1.38.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j8vzl1cfpznjq5pg3pr7jrg461l7m6zx-coroot-node-agent-1.38.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent
