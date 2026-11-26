From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-solaredge-exporter: 0.1.10 -> 0.1.11
Date: Thu, 26 Nov 2026 04:43:27 +0000
Message-ID: <592742.c7182845652@nixpkgs.nixlore.dev>
In-Reply-To: <592742@nixpkgs.nixlore.dev>
References: <592742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592742#issuecomment-7182845652
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592742`
Commit: [`5a3b6d9e47834cea9433e5aebf1a7fb0daf1fa51`](https://github.com/NixOS/nixpkgs/commit/5a3b6d9e47834cea9433e5aebf1a7fb0daf1fa51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a3b6d9e47834cea9433e5aebf1a7fb0daf1fa51..pull/592742/head))
Merge: [`a67c27d531dd78cc85f28efa826d5bdf14506053`](https://github.com/NixOS/nixpkgs/commit/a67c27d531dd78cc85f28efa826d5bdf14506053)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45755375348/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rin7j4wbgxfayg33bcvsb3i02lbv4b91-prometheus-solaredge-exporter-0.1.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nfz9r5qi2in5yxr1j2gavgaf5p2snc2p-prometheus-solaredge-exporter-0.1.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blsvwabhxfbrf8l1rbgn9h6z855hv333-prometheus-solaredge-exporter-0.1.11
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- prometheus-solaredge-exporter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- prometheus-solaredge-exporter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- prometheus-solaredge-exporter
