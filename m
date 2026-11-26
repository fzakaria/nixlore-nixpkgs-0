From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seq-cli: 2026.1.02662 -> 2026.2.02674
Date: Thu, 26 Nov 2026 07:04:41 +0000
Message-ID: <592588.c7185072100@nixpkgs.nixlore.dev>
In-Reply-To: <592588@nixpkgs.nixlore.dev>
References: <592588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592588#issuecomment-7185072100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592588`
Commit: [`01b1eb4cd6c01b75cfc279f6c5b828f632f2f607`](https://github.com/NixOS/nixpkgs/commit/01b1eb4cd6c01b75cfc279f6c5b828f632f2f607) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01b1eb4cd6c01b75cfc279f6c5b828f632f2f607..pull/592588/head))
Merge: [`9cdbb07199242613efa638aaf59583e696a19b4f`](https://github.com/NixOS/nixpkgs/commit/9cdbb07199242613efa638aaf59583e696a19b4f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45770313597/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mi6jnlgrl9h03jsph0mcqgm7w0s4adr3-seq-cli-2026.2.02674
```
---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- seq-cli
