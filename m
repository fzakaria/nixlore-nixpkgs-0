From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: Drop versions 2.32 and 2.33
Date: Thu, 02 Apr 2026 06:25:14 +0000
Message-ID: <505787.c4174971403@nixpkgs.nixlore.dev>
In-Reply-To: <505787@nixpkgs.nixlore.dev>
References: <505787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505787#issuecomment-4174971403
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-2.32` was the latest version that works with `contentAddressedByDefault = true;`:
- https://github.com/NixOS/nix/issues/15003

Any chance to get it back? Or have a hack in `nixpkgs` to make ti work again?
