From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amp-cli: 0.0.1794124830-gd53e62 -> 0.0.1795176040-g0dd132
Date: Fri, 20 Nov 2026 20:39:01 +0000
Message-ID: <590902.c7050078329@nixpkgs.nixlore.dev>
In-Reply-To: <590902@nixpkgs.nixlore.dev>
References: <590902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590902#issuecomment-7050078329
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590902`
Commit: [`d9e141e2eacd852d4dfacb8ae0608a40b8526be9`](https://github.com/NixOS/nixpkgs/commit/d9e141e2eacd852d4dfacb8ae0608a40b8526be9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9e141e2eacd852d4dfacb8ae0608a40b8526be9..pull/590902/head))
Merge: [`6f8fea3ce17d6c130545539b8901e12625aef2e8`](https://github.com/NixOS/nixpkgs/commit/6f8fea3ce17d6c130545539b8901e12625aef2e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44811761139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2vjj8wc65wi6056bp59ycjjff90pf33j-amp-cli-0.0.1795176040-g0dd132
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4398mfpmhhsg75gbbsxqg5vig26j7mfn-amp-cli-0.0.1795176040-g0dd132
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9lzi361srv6xckvi3sw9bf0irx8rbcaq-amp-cli-0.0.1795176040-g0dd132
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- amp-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- amp-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- amp-cli
