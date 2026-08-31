From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 2.8.0 -> 2.9.4
Date: Mon, 31 Aug 2026 13:26:27 +0000
Message-ID: <557524.r5067005038@nixpkgs.nixlore.dev>
In-Reply-To: <557524@nixpkgs.nixlore.dev>
References: <557524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557524#pullrequestreview-5067005038
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested the fluffychat binary + a few other binaries affected by the sqlite changes, and they looked fine (i don't use the other apps so it was pretty surface-level but nothing stood out).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557524`
Commit: `228e99bde091ab69413fa89b777ee8d68d5a56db`

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- commet-chat
- ente-auth
- fladder
- fluffychat
- fluffychat-web
- interstellar
- libretrack
- mhabit
- plezy
- vscode-runner
- windsend

Reviewed-by: blokyk <blokyk@users.noreply.github.com>
