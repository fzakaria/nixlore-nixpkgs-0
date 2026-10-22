From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtranslator: 50.0 -> 51.0
Date: Thu, 22 Oct 2026 15:36:53 +0000
Message-ID: <564110.c6344732159@nixpkgs.nixlore.dev>
In-Reply-To: <564110@nixpkgs.nixlore.dev>
References: <564110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564110#issuecomment-6344732159
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 564110`
Commit: [`83d3150cf424ebf2ea575e1ef1fb9cf6c503d09d`](https://github.com/NixOS/nixpkgs/commit/83d3150cf424ebf2ea575e1ef1fb9cf6c503d09d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83d3150cf424ebf2ea575e1ef1fb9cf6c503d09d..pull/564110/head))
Merge: [`7469f186a8793f0e1dc8334bfb5fdc2e31ae17a9`](https://github.com/NixOS/nixpkgs/commit/7469f186a8793f0e1dc8334bfb5fdc2e31ae17a9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39805014694/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31kfc1g64dl26nhzjqm3m2349r00jp34-gtranslator-51.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zpmp18wc09ak9k5hcr5s9xxh979ifhaj-gtranslator-51.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gtranslator

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gtranslator

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
