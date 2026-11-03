From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluida-lv2: 0.9.5 -> 0.9.6
Date: Tue, 03 Nov 2026 04:36:26 +0000
Message-ID: <582309.c6595566096@nixpkgs.nixlore.dev>
In-Reply-To: <582309@nixpkgs.nixlore.dev>
References: <582309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582309#issuecomment-6595566096
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582309`
Commit: [`ffe2de1465f24f1d56522f63ab51cb124a391855`](https://github.com/NixOS/nixpkgs/commit/ffe2de1465f24f1d56522f63ab51cb124a391855) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffe2de1465f24f1d56522f63ab51cb124a391855..pull/582309/head))
Merge: [`ff4d0ebc4a9bbbbe7e36cc02b8b8bd49bd59a783`](https://github.com/NixOS/nixpkgs/commit/ff4d0ebc4a9bbbbe7e36cc02b8b8bd49bd59a783)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41578849501/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i9xi8zspq3dbvmiwrpjl5yfflga1nzbm-fluida-lv2-0.9.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fluida-lv2

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
