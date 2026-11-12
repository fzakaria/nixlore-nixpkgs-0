From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypnotix: 5.7 -> 5.8
Date: Thu, 12 Nov 2026 15:29:47 +0000
Message-ID: <586699.c6827906183@nixpkgs.nixlore.dev>
In-Reply-To: <586699@nixpkgs.nixlore.dev>
References: <586699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586699#issuecomment-6827906183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586699`
Commit: [`45e1349ed057397cbad201b4204eabb063378289`](https://github.com/NixOS/nixpkgs/commit/45e1349ed057397cbad201b4204eabb063378289) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45e1349ed057397cbad201b4204eabb063378289..pull/586699/head))
Merge: [`ca813c8da8eca144e3c4f2ce5ab12604be55324c`](https://github.com/NixOS/nixpkgs/commit/ca813c8da8eca144e3c4f2ce5ab12604be55324c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43248012661/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mxkwi2m97q6lws75bqlwlq5p9y5gzf6x-hypnotix-5.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y8cj772qpqr1sbs0wgmvmsjwaz9wmh65-hypnotix-5.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hypnotix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hypnotix
