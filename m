From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-agent: 0.4.3 -> 0.4.4
Date: Sat, 07 Nov 2026 07:08:50 +0000
Message-ID: <584117.c6703742182@nixpkgs.nixlore.dev>
In-Reply-To: <584117@nixpkgs.nixlore.dev>
References: <584117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584117#issuecomment-6703742182
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584117`
Commit: [`0496fbfd96bdaf8b50f6de50e144c54e4ed8a542`](https://github.com/NixOS/nixpkgs/commit/0496fbfd96bdaf8b50f6de50e144c54e4ed8a542) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0496fbfd96bdaf8b50f6de50e144c54e4ed8a542..pull/584117/head))
Merge: [`d652f3656a11f2ece5348b606de00817ed19f09f`](https://github.com/NixOS/nixpkgs/commit/d652f3656a11f2ece5348b606de00817ed19f09f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349684537/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5s9rgfbwxkw4fsl97fq4jqzd0nr568mb-figma-agent-0.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hmn0bansy3qr9hxgbc43xw2v38aw7qx-figma-agent-0.4.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- figma-agent

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- figma-agent
