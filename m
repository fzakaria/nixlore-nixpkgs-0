From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cantata: 3.4.0 -> 3.5.0
Date: Fri, 23 Oct 2026 10:12:01 +0000
Message-ID: <554012.c6362559076@nixpkgs.nixlore.dev>
In-Reply-To: <554012@nixpkgs.nixlore.dev>
References: <554012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554012#issuecomment-6362559076
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554012`
Commit: [`1de5099acaab9ebbde6671e568e7282c46996849`](https://github.com/NixOS/nixpkgs/commit/1de5099acaab9ebbde6671e568e7282c46996849) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1de5099acaab9ebbde6671e568e7282c46996849..pull/554012/head))
Merge: [`7087bc30a9b75eb8d796a8d5de5c93d5642a51cc`](https://github.com/NixOS/nixpkgs/commit/7087bc30a9b75eb8d796a8d5de5c93d5642a51cc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39936174489/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/72a48f1fm32gwly8nxlz8ny91agpr1ir-cantata-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9qpa3cbljczm2x7b4gs1lqj0xnkk896n-cantata-3.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cantata

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cantata

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
