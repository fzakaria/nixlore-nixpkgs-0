From: "neonvoidx" <neonvoidx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-mono: Failure on dependency with python313Packages.picosvg
Date: Tue, 24 Feb 2026 18:06:50 +0000
Message-ID: <493679.c3953829932@nixpkgs.nixlore.dev>
In-Reply-To: <493679@nixpkgs.nixlore.dev>
References: <493679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493679#issuecomment-3953829932
X-GitHub-Login: neonvoidx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Just tried rebuilding, same issue unfortunately, this commit looks like its in master though, im on unstable, shouldn't it work if that was the case
> 
> Not yet, the commit hasn't propagated to nixos-unstable yet: https://nixpkgs-tracker.ocfox.me/?pr=493376 The hydra build system needs to get around to doing another release

oh ok thanks, ill track it with that. idk why but i thought if it made it to master it was then considered in nixos-untsable, I'm still a little new to nix
