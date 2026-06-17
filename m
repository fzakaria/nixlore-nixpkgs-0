From: "mBornand" <mBornand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf-unwrapped: 151.0.2-1 -> 152.0-1
Date: Wed, 17 Jun 2026 15:41:09 +0000
Message-ID: <527571.c4732387978@nixpkgs.nixlore.dev>
In-Reply-To: <527571@nixpkgs.nixlore.dev>
References: <527571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527571#issuecomment-4732387978
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527571 --extra-nixpkgs-config '{ allowInsecurePredicate = x: builtins.elem x.pname [ "librewolf" "librewolf-unwrapped" ]; }'`
Commit: `4fb676193ca9cc8662c2cb87f7e4339360472b18`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- librewolf
- librewolf-unwrapped
