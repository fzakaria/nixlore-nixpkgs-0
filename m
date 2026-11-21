From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-secrets: 3.1.2 -> 3.2.0
Date: Sat, 21 Nov 2026 22:01:52 +0000
Message-ID: <591168.c7069889749@nixpkgs.nixlore.dev>
In-Reply-To: <591168@nixpkgs.nixlore.dev>
References: <591168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591168#issuecomment-7069889749
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591168`
Commit: [`b82965e815e4b24ac668f2febd8d7bce13aa3bfe`](https://github.com/NixOS/nixpkgs/commit/b82965e815e4b24ac668f2febd8d7bce13aa3bfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b82965e815e4b24ac668f2febd8d7bce13aa3bfe..pull/591168/head))
Merge: [`b03e670848a75a971c9dda5bd52f3f284d92d865`](https://github.com/NixOS/nixpkgs/commit/b03e670848a75a971c9dda5bd52f3f284d92d865)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954376556/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6yzrngdjpyvy80kzxp0dbq0667i8f9x0-python3.14-netbox-secrets-3.2.0 \
  /nix/store/fb31gcf21nrsw34y6a17s8i1fg4ydkg4-python3.14-netbox-secrets-3.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gipxh12wbnvmdh53nh02ny3qzk5j5nfw-python3.14-netbox-secrets-3.2.0 \
  /nix/store/rydrydxzry6h0nfq15l2jh4rqr3fq2fk-python3.14-netbox-secrets-3.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-secrets

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-secrets
