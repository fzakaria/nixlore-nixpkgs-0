From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fan2go: 0.15.0 -> 0.16.0
Date: Thu, 12 Nov 2026 15:15:44 +0000
Message-ID: <586998.c6827547584@nixpkgs.nixlore.dev>
In-Reply-To: <586998@nixpkgs.nixlore.dev>
References: <586998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586998#issuecomment-6827547584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586998`
Commit: [`6f49a46016576ac848937d3cd3d30302466db765`](https://github.com/NixOS/nixpkgs/commit/6f49a46016576ac848937d3cd3d30302466db765) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f49a46016576ac848937d3cd3d30302466db765..pull/586998/head))
Merge: [`00341493f6ba962af12d755bc2030ac4f79c22aa`](https://github.com/NixOS/nixpkgs/commit/00341493f6ba962af12d755bc2030ac4f79c22aa)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43245169930/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j9i0mpvim47ws10b5b67qyzfa6ll26p5-fan2go-0.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zn325adhdxgsyhp15iyrfzg7bwajy0gi-fan2go-0.16.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fan2go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fan2go
