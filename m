From: "liamthexpl0rer" <liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] easyrpg-player, liblcf: modernize & cleanup
Date: Wed, 28 Oct 2026 17:18:37 +0000
Message-ID: <578992.r5686807851@nixpkgs.nixlore.dev>
In-Reply-To: <578992@nixpkgs.nixlore.dev>
References: <578992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578992#pullrequestreview-5686807851
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```sh
❯ nix run github:NixOS/nixpkgs/pull/578992/head#easyrpg-player
Debug: EasyRPG Player 0.8.1.1 started
Debug: ==============================
Debug: CLI: 
Debug: Clock: StdSteady steady=true period=ns (1 / 1000000000)
Debug: Seeded the RNG with 1793207845.
Debug: SDL3: Selected Pixel Format SDL_PIXELFORMAT_ABGR8888
```
Looks good to me. ;)

Reviewed-by: liamthexpl0rer <liamthexpl0rer@users.noreply.github.com>
