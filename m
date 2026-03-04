From: "CherryKitten" <CherryKitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: build web assets from source
Date: Wed, 04 Mar 2026 09:21:52 +0000
Message-ID: <495006.c3996276313@nixpkgs.nixlore.dev>
In-Reply-To: <495006@nixpkgs.nixlore.dev>
References: <495006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495006#issuecomment-3996276313
X-GitHub-Login: CherryKitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


I built it locally and it looks good, not seeing any differences in the final result, other than the one License file which is basically a source file and not needed in the final output.

@blakesmith do you have any concerns about this change that i might not be thinking about? If not, i think this can be merged.

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495006`
Commit: `6322568b7d1b91ab14c9520fd94410ba4826cd29`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- gotosocial
- nixpkgs-manual
