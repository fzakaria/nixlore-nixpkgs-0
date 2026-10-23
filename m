From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 5.9.98 -> 5.9.99
Date: Fri, 23 Oct 2026 09:05:59 +0000
Message-ID: <554400.c6361422616@nixpkgs.nixlore.dev>
In-Reply-To: <554400@nixpkgs.nixlore.dev>
References: <554400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554400#issuecomment-6361422616
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554400`
Commit: [`179497fa354be298196f1bf6f46200f25a7e32a1`](https://github.com/NixOS/nixpkgs/commit/179497fa354be298196f1bf6f46200f25a7e32a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/179497fa354be298196f1bf6f46200f25a7e32a1..pull/554400/head))
Merge: [`9c7a0341909f6b202d2e714e8a5bd1143b10db9f`](https://github.com/NixOS/nixpkgs/commit/9c7a0341909f6b202d2e714e8a5bd1143b10db9f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39928953366/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5rrkxj57lbhwyyhkwq3i3102zwmd3lr2-masterpdfeditor-5.9.99
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qds2565c8y311r5b1yncpv4r30a95n2a-masterpdfeditor-5.9.99
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- masterpdfeditor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- masterpdfeditor

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
