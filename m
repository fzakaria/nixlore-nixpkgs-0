From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmi-reference-fmus: 0.0.41 -> 0.0.42
Date: Sat, 24 Oct 2026 23:27:24 +0000
Message-ID: <577907.c6390871666@nixpkgs.nixlore.dev>
In-Reply-To: <577907@nixpkgs.nixlore.dev>
References: <577907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577907#issuecomment-6390871666
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577907`
Commit: [`00ce8acabb92d0b80be57902e38a49e5c59a5412`](https://github.com/NixOS/nixpkgs/commit/00ce8acabb92d0b80be57902e38a49e5c59a5412) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/00ce8acabb92d0b80be57902e38a49e5c59a5412..pull/577907/head))
Merge: [`34686e3b52a3b77f8abd4f017a53333f2832d38a`](https://github.com/NixOS/nixpkgs/commit/34686e3b52a3b77f8abd4f017a53333f2832d38a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142626484/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ph5msp5pni3md22zdq6zs8wj4x2jly2b-reference-fmus-0.0.42
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68kqdqds0mbimb10f7zn7ag6m92q5fws-reference-fmus-0.0.42
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fmi-reference-fmus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fmi-reference-fmus
