From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benthos: 4.84.0 -> 4.86.0
Date: Mon, 30 Nov 2026 00:44:07 +0000
Message-ID: <595010.c7265531853@nixpkgs.nixlore.dev>
In-Reply-To: <595010@nixpkgs.nixlore.dev>
References: <595010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595010#issuecomment-7265531853
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595010`
Commit: [`00075b7624065177b67433348b218ce6528ce54f`](https://github.com/NixOS/nixpkgs/commit/00075b7624065177b67433348b218ce6528ce54f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00075b7624065177b67433348b218ce6528ce54f..pull/595010/head))
Merge: [`e327b30ac2ba4ab1f7d068e134447c5ed0993d5a`](https://github.com/NixOS/nixpkgs/commit/e327b30ac2ba4ab1f7d068e134447c5ed0993d5a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46329627293/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ms4zqbm5bw5cjljj0p977y1a8ky97m6i-benthos-4.85.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3pnyapkzsc9dlflslwmhvzsk6q4sdf7a-benthos-4.85.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y6dxlmv1ch53wl72rf6xpnlx594x4c7h-benthos-4.85.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- benthos

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- benthos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- benthos
