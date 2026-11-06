From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extra-container: 0.17 -> 1.0.1
Date: Fri, 06 Nov 2026 01:31:54 +0000
Message-ID: <583029.c6674303009@nixpkgs.nixlore.dev>
In-Reply-To: <583029@nixpkgs.nixlore.dev>
References: <583029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583029#issuecomment-6674303009
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583029`
Commit: [`a87e54484f76cc155fb9877375894a4bd87e8031`](https://github.com/NixOS/nixpkgs/commit/a87e54484f76cc155fb9877375894a4bd87e8031) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a87e54484f76cc155fb9877375894a4bd87e8031..pull/583029/head))
Merge: [`3331c72660751afe33713f6f86be82d92de7b472`](https://github.com/NixOS/nixpkgs/commit/3331c72660751afe33713f6f86be82d92de7b472)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42144176299/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jygnxb1hyx3kgpxrgmhqgsz242g3y50y-extra-container-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljv8pkd10fp8ijhfg5sa0xvk57hhflcn-extra-container-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- extra-container

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- extra-container
