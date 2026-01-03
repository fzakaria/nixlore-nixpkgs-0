From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Sat, 03 Jan 2026 11:33:32 +0000
Message-ID: <471712.c3706992629@nixpkgs.nixlore.dev>
In-Reply-To: <471712@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#issuecomment-3706992629
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  (`librelane --smoke-test` must pass.)

It does now.

> The overlays we use to get LibreLane working entirely in Nix are not up to nixpkgs standards and they would take a monumental effort to get them there. That's why I haven't bothered myself. https://github.com/librelane/librelane/blob/c68e32b888bb5f42fec75fa0d8bcc7fb8c994ab6/default.nix

I didn't look very close at those.

@donn Can you take a look whether I forgot something? As mentioned above, the smoke test works for me now.
