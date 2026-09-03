From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyopenjtalk-plus: init at 0.4.1.post9, enable japanese support on piper-tts
Date: Thu, 03 Sep 2026 02:22:40 +0000
Message-ID: <556403.c5519361061@nixpkgs.nixlore.dev>
In-Reply-To: <556403@nixpkgs.nixlore.dev>
References: <556403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556403#issuecomment-5519361061
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt As a maintainer, would it be possible for you to have a cursory look at the piper-tts changes, and merge this PR if they look fine to you? SuperSandro2000, who made the latest update to piper-tts already approved, and I don't think TomaSajt (who maintains the non-`-plus` pyopenjtalk package) has any further comments.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556403`
Commit: `1a619535dd7f02677a555541e53d96f7f0872999`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- local-ai

  :white_check_mark: 11 packages built:

- calibre
- convertx
- piper-tts
- python313Packages.pyopenjtalk-plus
- python314Packages.pyopenjtalk-plus
- python314Packages.sudachidict-core
- python314Packages.sudachidict-full
- python314Packages.sudachidict-small
- python314Packages.sudachipy
- unbook
- wyoming-piper
