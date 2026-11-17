From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeromq: enable structuredAttrs, use --replace-fail
Date: Tue, 17 Nov 2026 15:58:19 +0000
Message-ID: <589097.c6953317181@nixpkgs.nixlore.dev>
In-Reply-To: <589097@nixpkgs.nixlore.dev>
References: <589097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589097#issuecomment-6953317181
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589097 -p zeromq`
Commit: [`d4862625d28c511b1b3065e04a5f17db1ac203e9`](https://github.com/NixOS/nixpkgs/commit/d4862625d28c511b1b3065e04a5f17db1ac203e9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d4862625d28c511b1b3065e04a5f17db1ac203e9..pull/589097/head))
Merge: [`bc117254e32eb5f1e6f0e8456abc93af3adcb848`](https://github.com/NixOS/nixpkgs/commit/bc117254e32eb5f1e6f0e8456abc93af3adcb848)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44096638680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/k6qyl5nmlr29gnm5zkjfm34n40yc4708-zeromq-4.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- zeromq
