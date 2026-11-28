From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fokus: 3.2.0 -> 3.2.1
Date: Sat, 28 Nov 2026 08:55:51 +0000
Message-ID: <594467.c7236903179@nixpkgs.nixlore.dev>
In-Reply-To: <594467@nixpkgs.nixlore.dev>
References: <594467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594467#issuecomment-7236903179
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594467`
Commit: [`061fbed5ee5504a9946ca40abdf6f4e018fc2ee1`](https://github.com/NixOS/nixpkgs/commit/061fbed5ee5504a9946ca40abdf6f4e018fc2ee1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/061fbed5ee5504a9946ca40abdf6f4e018fc2ee1..pull/594467/head))
Merge: [`2ee6f774552ce87df96d74fff946eaa63ea863a1`](https://github.com/NixOS/nixpkgs/commit/2ee6f774552ce87df96d74fff946eaa63ea863a1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46127938302/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sk1zag6awqx3ixd6f0z1ikrrqjzhah32-fokus-3.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hv604ips19h4lkbwmxnbza4k2vqzg31-fokus-3.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fokus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fokus
