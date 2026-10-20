From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3pystatus: 3.35-unstable-2026-10-02 -> 3.35-unstable-2026-10-07
Date: Tue, 20 Oct 2026 05:21:54 +0000
Message-ID: <574781.c6284026824@nixpkgs.nixlore.dev>
In-Reply-To: <574781@nixpkgs.nixlore.dev>
References: <574781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574781#issuecomment-6284026824
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574781`
Commit: [`a6493c107d5bd511c2b3f5f1d27f179a69722db9`](https://github.com/NixOS/nixpkgs/commit/a6493c107d5bd511c2b3f5f1d27f179a69722db9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6493c107d5bd511c2b3f5f1d27f179a69722db9..pull/574781/head))
Merge: [`1cfd761f6ed6e7adfe4368da97055fd3c50c33a8`](https://github.com/NixOS/nixpkgs/commit/1cfd761f6ed6e7adfe4368da97055fd3c50c33a8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39374168325/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nqsb4fhx5szrifcchzgi1dzqfw5pnsbi-i3pystatus-3.35-unstable-2026-10-07 \
  /nix/store/rhs13rmjrl75bngawszh1rjwcf1vhi04-i3pystatus-3.35-unstable-2026-10-07-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7zx70026w0nhar4niy0mr2pm10dr1qqx-i3pystatus-3.35-unstable-2026-10-07-dist \
  /nix/store/l4sf2bcf1269aprhbpsxqc52gxvfnx1j-i3pystatus-3.35-unstable-2026-10-07
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- i3pystatus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- i3pystatus

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
