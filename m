From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Thu, 03 Sep 2026 23:03:33 +0000
Message-ID: <552662.c5533246499@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5533246499
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552662 --package tests.fetchurl`
Commit: `df8e1e8b01fbf24069ef615d1e9d364eb2dc934f`

---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- tests.fetchurl.flag-appending-curlOpts
- tests.fetchurl.flag-appending-curlOptsEnv
- tests.fetchurl.flag-appending-curlOptsList
- tests.fetchurl.flag-appending-netrcPhase-curlOpts
- tests.fetchurl.flag-appending-netrcPhase-curlOptsList
- tests.fetchurl.hashedMirrors
- tests.fetchurl.hashedMirrorsFromEnv
- tests.fetchurl.header
- tests.fetchurl.multipleHashedMirrors
- tests.fetchurl.no-skipPostFetch
- tests.fetchurl.showURLs-urls-mirrors
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
