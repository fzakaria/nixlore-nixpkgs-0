From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: add a `slim` passthru helper
Date: Wed, 25 Mar 2026 14:03:36 +0000
Message-ID: <503326.c4126868100@nixpkgs.nixlore.dev>
In-Reply-To: <503326@nixpkgs.nixlore.dev>
References: <503326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503326#issuecomment-4126868100
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've opened https://github.com/NixOS/nixpkgs/pull/503386 as yet another alternative, PTAL.

> would have to somehow make sure the `nixpkgs` is overridden with that change, which I'm not sure is easy(/possible?) to do.

That's certainly possible, see https://nixos.wiki/wiki/Overlays#In_a_Nix_flake.
