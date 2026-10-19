From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.battery_notes: 3.7.1 -> 3.7.2
Date: Mon, 19 Oct 2026 23:32:04 +0000
Message-ID: <575355.c6279666874@nixpkgs.nixlore.dev>
In-Reply-To: <575355@nixpkgs.nixlore.dev>
References: <575355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575355#issuecomment-6279666874
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575355`
Commit: [`9c216363957c52b7291cfdc200424d8409efc39e`](https://github.com/NixOS/nixpkgs/commit/9c216363957c52b7291cfdc200424d8409efc39e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c216363957c52b7291cfdc200424d8409efc39e..pull/575355/head))
Merge: [`11f3ea140860c20c3923fcca065f3923b5716d2a`](https://github.com/NixOS/nixpkgs/commit/11f3ea140860c20c3923fcca065f3923b5716d2a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39341218014/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zf8qnx6r3am6f7pndw03pwyqlslscl5p-python3.14-andrew-codechimp-battery_notes-3.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxmg2xfawhs2s67hcca3076bc1y5wki0-python3.14-andrew-codechimp-battery_notes-3.7.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.battery_notes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- home-assistant-custom-components.battery_notes

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
