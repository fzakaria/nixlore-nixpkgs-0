From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages.PerlLanguageServer: 2.6.1 -> 2.6.2; perl-language-server: init at 2.6.2
Date: Tue, 20 Oct 2026 23:42:51 +0000
Message-ID: <494908.c6304313404@nixpkgs.nixlore.dev>
In-Reply-To: <494908@nixpkgs.nixlore.dev>
References: <494908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494908#issuecomment-6304313404
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 494908`
Commit: [`a23ef54986a3c0673f1e48ab5ead59f5280b8954`](https://github.com/NixOS/nixpkgs/commit/a23ef54986a3c0673f1e48ab5ead59f5280b8954) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a23ef54986a3c0673f1e48ab5ead59f5280b8954..pull/494908/head))
Merge: [`ce09c26abc4298b0c910f782b027e3345f13d2ae`](https://github.com/NixOS/nixpkgs/commit/ce09c26abc4298b0c910f782b027e3345f13d2ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39515727982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iyf1rzgv17yb2xy0d3iid40han5l830h-perl5.42.3-perl-language-server-2.6.2-devdoc \
  /nix/store/i3dzm07q1m64g63impj53v38bhi25i5n-perl5.42.3-perl-language-server-2.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91rp2sb1yx58452055n8mw8dzw31q7vk-perl5.42.3-perl-language-server-2.6.2-devdoc \
  /nix/store/xcksgnc7400s63k8glnb0949v1667q47-perl5.42.3-perl-language-server-2.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fqgkb6agncwdhwvhs4pscja04izax8c8-perl5.42.3-perl-language-server-2.6.2 \
  /nix/store/nnf88mxzj5jbv51xb03x227kpv5zyy5i-perl5.42.3-perl-language-server-2.6.2-devdoc
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perl-language-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perl-language-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perl-language-server
