From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: enable strictDeps, rework mirrorsFile
Date: Wed, 09 Sep 2026 10:58:17 +0000
Message-ID: <552662.c5600727418@nixpkgs.nixlore.dev>
In-Reply-To: <552662@nixpkgs.nixlore.dev>
References: <552662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552662#issuecomment-5600727418
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552662 --package tests.fetchurl`
Commit: `0f67c88e0d89dc630392609ae4aad0133e26740c`

---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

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
- tests.fetchurl.urls-env-mirrors
- tests.fetchurl.urls-mirrors
- tests.fetchurl.urls-simple
