From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment.evisum: 2.0.12 -> 2.0.13
Date: Sat, 07 Nov 2026 06:45:59 +0000
Message-ID: <584297.c6703530754@nixpkgs.nixlore.dev>
In-Reply-To: <584297@nixpkgs.nixlore.dev>
References: <584297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584297#issuecomment-6703530754
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584297`
Commit: [`fa7f9210412600c90cb62fd19eb0aa2fa86e4801`](https://github.com/NixOS/nixpkgs/commit/fa7f9210412600c90cb62fd19eb0aa2fa86e4801) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa7f9210412600c90cb62fd19eb0aa2fa86e4801..pull/584297/head))
Merge: [`facc150ea9505d94d24a3e8e6765878ee5d248ee`](https://github.com/NixOS/nixpkgs/commit/facc150ea9505d94d24a3e8e6765878ee5d248ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348277370/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rgppnyqikj09v09q9n3dm696w08vy2s-evisum-2.0.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wyxxawch8k0hsy0md3z09abv001gqawf-evisum-2.0.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- enlightenment.evisum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- enlightenment.evisum
