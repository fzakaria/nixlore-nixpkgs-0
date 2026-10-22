From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kurve: 3.5.1 -> 3.6.1
Date: Thu, 22 Oct 2026 20:38:14 +0000
Message-ID: <561813.c6350789454@nixpkgs.nixlore.dev>
In-Reply-To: <561813@nixpkgs.nixlore.dev>
References: <561813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561813#issuecomment-6350789454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561813`
Commit: [`d0ca661bcfc5fa888d63d1fd07de9101cb007bfd`](https://github.com/NixOS/nixpkgs/commit/d0ca661bcfc5fa888d63d1fd07de9101cb007bfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0ca661bcfc5fa888d63d1fd07de9101cb007bfd..pull/561813/head))
Merge: [`df791750dc6304e3cad6a68892c9ed529864e069`](https://github.com/NixOS/nixpkgs/commit/df791750dc6304e3cad6a68892c9ed529864e069)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39847910176/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9a3jlpwfakc8fc6rjbdfddfl21yclkdi-kurve-3.6.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v179zba7yijncy0lhadnkxvnrs01by8c-kurve-3.6.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kurve

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kurve

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
