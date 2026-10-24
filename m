From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coroot-node-agent: 1.36.1 -> 1.38.2
Date: Sat, 24 Oct 2026 23:21:57 +0000
Message-ID: <578102.c6390823513@nixpkgs.nixlore.dev>
In-Reply-To: <578102@nixpkgs.nixlore.dev>
References: <578102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578102#issuecomment-6390823513
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578102`
Commit: [`f760e193d262b7e6ef32ffbe53edc61f4a7651fe`](https://github.com/NixOS/nixpkgs/commit/f760e193d262b7e6ef32ffbe53edc61f4a7651fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f760e193d262b7e6ef32ffbe53edc61f4a7651fe..pull/578102/head))
Merge: [`8f2bb774d025ae9d5e5b234e8fee1bda932aa588`](https://github.com/NixOS/nixpkgs/commit/8f2bb774d025ae9d5e5b234e8fee1bda932aa588)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142075159/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l29qvwhlccsabv74z939l2h1lcb7y9a5-coroot-node-agent-1.37.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jpa0g5lsmgqdxd05wzj9nr6bc3dndaqr-coroot-node-agent-1.37.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- coroot-node-agent
