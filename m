From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino-intel-npu-compiler: 2026.38-rc1 -> 2026.44-rc1
Date: Tue, 24 Nov 2026 07:13:52 +0000
Message-ID: <592226.c7124761338@nixpkgs.nixlore.dev>
In-Reply-To: <592226@nixpkgs.nixlore.dev>
References: <592226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592226#issuecomment-7124761338
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592226`
Commit: [`3cb6ebccea89691b63f6aff55dd0aa0ae1f3ac1c`](https://github.com/NixOS/nixpkgs/commit/3cb6ebccea89691b63f6aff55dd0aa0ae1f3ac1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3cb6ebccea89691b63f6aff55dd0aa0ae1f3ac1c..pull/592226/head))
Merge: [`f5c6de0ca46305f47305ef74f29005dcf6ff3446`](https://github.com/NixOS/nixpkgs/commit/f5c6de0ca46305f47305ef74f29005dcf6ff3446)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45327141114/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gxkhx8vngx73cq04xgmwsmj1i9j9kkyh-intel-npu-driver-1.38.0-firmware \
  /nix/store/q7jmvxja6nfd573996k5vgs54xk0frm7-intel-npu-driver-1.38.0 \
  /nix/store/lk6n8xmmrm85dka7yn6qhdl0h9cgan03-intel-npu-driver-1.38.0-validation \
  /nix/store/91acb6jjc92n74n9ylwidkmn4s53w78h-openvino-intel-npu-compiler-2026.44-rc1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- openvino-intel-npu-compiler
- intel-npu-driver
