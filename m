From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu: enable __structuredAttrs and strictDeps
Date: Mon, 03 Aug 2026 00:16:45 +0000
Message-ID: <548140.c5161051815@nixpkgs.nixlore.dev>
In-Reply-To: <548140@nixpkgs.nixlore.dev>
References: <548140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548140#issuecomment-5161051815
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 548140`
Commit: `f49b48c48e3047f02a9d7cb9ad5577ca44b37014`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- bisq1
- bisq2
- cryptomator
- sparrow

  :white_check_mark: 7 packages built:

- cryptomator-cli
- gradle-dependency-tree-diff
- zulu (zulu21)
- zulu11
- zulu17
- zulu25
- zulu8

Failures due to (at least) https://github.com/NixOS/nixpkgs/pull/547452
