From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.econet300: 1.3.6 -> 1.3.9
Date: Fri, 20 Nov 2026 20:45:28 +0000
Message-ID: <590711.c7050205752@nixpkgs.nixlore.dev>
In-Reply-To: <590711@nixpkgs.nixlore.dev>
References: <590711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590711#issuecomment-7050205752
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590711`
Commit: [`38e1bc9fe41e90388ad1eca27d719d6569368a8d`](https://github.com/NixOS/nixpkgs/commit/38e1bc9fe41e90388ad1eca27d719d6569368a8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38e1bc9fe41e90388ad1eca27d719d6569368a8d..pull/590711/head))
Merge: [`5715169fac837f2d7cf3150a47ea62ffcce05dd7`](https://github.com/NixOS/nixpkgs/commit/5715169fac837f2d7cf3150a47ea62ffcce05dd7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44813920342/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/svssjkqdqk937a1vvww49mi0ryj1i1i1-python3.14-jontofront-econet300-1.3.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qqm8gc69wffxil4z0cfs1yibl4gxs69d-python3.14-jontofront-econet300-1.3.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.econet300

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.econet300
