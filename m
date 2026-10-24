From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.ingress: 1.3.2 -> 1.4.0
Date: Sat, 24 Oct 2026 22:49:17 +0000
Message-ID: <578339.c6390524948@nixpkgs.nixlore.dev>
In-Reply-To: <578339@nixpkgs.nixlore.dev>
References: <578339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578339#issuecomment-6390524948
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578339`
Commit: [`5a6713605b37e3c14bdde7eb7899287b8cceb1c7`](https://github.com/NixOS/nixpkgs/commit/5a6713605b37e3c14bdde7eb7899287b8cceb1c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a6713605b37e3c14bdde7eb7899287b8cceb1c7..pull/578339/head))
Merge: [`5a71a50a60c510979457550fed502ea9cb1bc4e2`](https://github.com/NixOS/nixpkgs/commit/5a71a50a60c510979457550fed502ea9cb1bc4e2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40140016776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zavf20p7z202ac3nf93ldg5rrhhx0jrx-python3.14-lovelylain-ingress-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/08w60x0waxm9kkmzjlsb3qy0nnbgi7hx-python3.14-lovelylain-ingress-1.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.ingress

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.ingress
