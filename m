From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soapui: 5.10.0 -> 5.10.1
Date: Sat, 21 Nov 2026 22:08:03 +0000
Message-ID: <591119.c7069962778@nixpkgs.nixlore.dev>
In-Reply-To: <591119@nixpkgs.nixlore.dev>
References: <591119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591119#issuecomment-7069962778
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591119`
Commit: [`0ba494f42ce39934caf6c692c6e10f1a1daf6efb`](https://github.com/NixOS/nixpkgs/commit/0ba494f42ce39934caf6c692c6e10f1a1daf6efb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ba494f42ce39934caf6c692c6e10f1a1daf6efb..pull/591119/head))
Merge: [`e725d838cd330570c2c8a8b0c95438ebce9c14d7`](https://github.com/NixOS/nixpkgs/commit/e725d838cd330570c2c8a8b0c95438ebce9c14d7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44954858011/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ygnvwc7wp8hibij0s9wc6iscsbbr9nbn-soapui-5.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrsvchpv4hvmdmb2ra4rgs0kca29kq8b-soapui-5.10.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- soapui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- soapui
