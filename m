From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.planta: 1.4.0 -> 1.5.0
Date: Sun, 22 Nov 2026 08:11:41 +0000
Message-ID: <591505.c7076367495@nixpkgs.nixlore.dev>
In-Reply-To: <591505@nixpkgs.nixlore.dev>
References: <591505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591505#issuecomment-7076367495
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591505`
Commit: [`717d08e0eb3484010b35ba96cce2123e3afc8a52`](https://github.com/NixOS/nixpkgs/commit/717d08e0eb3484010b35ba96cce2123e3afc8a52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/717d08e0eb3484010b35ba96cce2123e3afc8a52..pull/591505/head))
Merge: [`37684f2df9b5076eea5552740bf20157d7c921de`](https://github.com/NixOS/nixpkgs/commit/37684f2df9b5076eea5552740bf20157d7c921de)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45001491198/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gkyv8niz5m1sgs9k5h0r9amfy30q7853-python3.14-natekspencer-planta-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x6905yrpgrn3pp5aky9k04fp9lbj7pwn-python3.14-natekspencer-planta-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.planta

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.planta
