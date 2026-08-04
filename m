From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qgis: 4.0.3 -> 4.2.1
Date: Tue, 04 Aug 2026 10:41:30 +0000
Message-ID: <548812.c5177901680@nixpkgs.nixlore.dev>
In-Reply-To: <548812@nixpkgs.nixlore.dev>
References: <548812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548812#issuecomment-5177901680
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 548812`
Commit: [`aea30151067eeb733bf932d6bc16ee033c08bcfb`](https://github.com/NixOS/nixpkgs/commit/aea30151067eeb733bf932d6bc16ee033c08bcfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aea30151067eeb733bf932d6bc16ee033c08bcfb..pull/548812/head))
Merge: [`59a61ac226a00dc0ad79737eeb09d28c276f09b4`](https://github.com/NixOS/nixpkgs/commit/59a61ac226a00dc0ad79737eeb09d28c276f09b4)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/30891438463/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/h5hs40pn6hpy9gvy3r8b40mpgh6986pj-qgis-unwrapped-4.2.1-man \
  /nix/store/x6w9z628a4vsp71cd08y0i0qdxvwbs1q-qgis-4.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qgis
