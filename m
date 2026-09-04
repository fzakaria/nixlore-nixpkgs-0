From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] multiple-outputs.sh: Fix propagatedBuildOutputs and structuredAttrs
Date: Fri, 04 Sep 2026 13:45:01 +0000
Message-ID: <553979.c5541335195@nixpkgs.nixlore.dev>
In-Reply-To: <553979@nixpkgs.nixlore.dev>
References: <553979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553979#issuecomment-5541335195
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553979 --package gnucobol --package tzdata --package stdenv --package stdenvNoCC`
Commit: `3060e37e5aa36f7c63c4a8122613aaaa4907f950`

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gnucobol
- stdenv
- stdenvNoCC
- tzdata

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- gnucobol

  :white_check_mark: 3 packages built:

- stdenv
- stdenvNoCC
- tzdata
