From: "Bad3r" <Bad3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.{pyimg4,smart-meter-texas}: fix against asn1 3.x by adding asn1_2
Date: Mon, 24 Aug 2026 04:39:20 +0000
Message-ID: <555937.c5390808973@nixpkgs.nixlore.dev>
In-Reply-To: <555937@nixpkgs.nixlore.dev>
References: <555937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555937#issuecomment-5390808973
X-GitHub-Login: Bad3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 555937`
Commit: `0d127b7d8b5b2d71c1a6fd62075b9932a11e9afb`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- python313Packages.asn1_2
- python313Packages.ipsw-parser
- python313Packages.pyimg4
- python313Packages.pymobiledevice3
- python313Packages.smart-meter-texas
- python314Packages.asn1_2
- python314Packages.ipsw-parser
- python314Packages.pyimg4
- python314Packages.pymobiledevice3
- python314Packages.smart-meter-texas
- tests.home-assistant-components.smart_meter_texas

Built on `x86_64-linux`, 0 failures, at head `0d127b7d8b5b` (supersedes the run above, which predates the `smart-meter-texas` commit). `tests.home-assistant-components.smart_meter_texas` is included and passes, so the Home Assistant side is covered.
