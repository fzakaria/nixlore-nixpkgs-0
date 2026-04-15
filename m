From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ghostunnel: Documentation rendering bug
Date: Wed, 15 Apr 2026 20:07:16 +0000
Message-ID: <432550.c4255111511@nixpkgs.nixlore.dev>
In-Reply-To: <432550@nixpkgs.nixlore.dev>
References: <432550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432550#issuecomment-4255111511
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this is a different module class that's not NixOS, and we create a separate page and search.nixos.org tab for it.

I feel like it should be a separate section in the nixpkgs manual like Modules, Options or Services (probably Services is the best) then the nixos, nix-darwin, etc manual links back to the nixpkgs manual, [However with search I feel like it's fine to stay where it is.](https://github.com/NixOS/nixos-search/pull/1192) Because it feels like it's in the correct place to define the documentation, because it's not exactly nixos.
