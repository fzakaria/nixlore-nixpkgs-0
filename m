From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netboxPlugins.netbox-documents: 0.8.5 -> 0.8.7
Date: Tue, 24 Nov 2026 04:13:59 +0000
Message-ID: <592406.c7121829573@nixpkgs.nixlore.dev>
In-Reply-To: <592406@nixpkgs.nixlore.dev>
References: <592406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592406#issuecomment-7121829573
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592406`
Commit: [`cfc0fa5daea26dd89c40c1478a58f6d7ab100a4c`](https://github.com/NixOS/nixpkgs/commit/cfc0fa5daea26dd89c40c1478a58f6d7ab100a4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cfc0fa5daea26dd89c40c1478a58f6d7ab100a4c..pull/592406/head))
Merge: [`45d817d6c65c03c2e0dbc716fb8cc38e8be4ad53`](https://github.com/NixOS/nixpkgs/commit/45d817d6c65c03c2e0dbc716fb8cc38e8be4ad53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45324648712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/afxs2pfq2s0f71fv3kk2j3c53nzjnh43-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/iw27vq8j8f4yr30i4mpij1am1zsy8kca-python3.14-netbox-documents-0.8.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kjvgwyji8h9m3ad48zpglplz02xbqz08-python3.14-netbox-documents-0.8.7-dist \
  /nix/store/lr1i6cjccci3pb8gkggv05qc8pimikmq-python3.14-netbox-documents-0.8.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-documents

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- netboxPlugins.netbox-documents
