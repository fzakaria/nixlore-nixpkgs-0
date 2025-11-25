From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify our stance on `nixpkgs-review`
Date: Tue, 25 Nov 2025 19:43:57 +0000
Message-ID: <426408.c3577306662@nixpkgs.nixlore.dev>
In-Reply-To: <426408@nixpkgs.nixlore.dev>
References: <426408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426408#issuecomment-3577306662
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps it would be more reasonable to abort at this point and only use local evaluation when explicitly requested with some new `--allow-local-eval` switch?

That would be better to raise [upstream](https://github.com/Mic92/nixpkgs-review), not here.

> Fwiw https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixpkgs-reviewFull/package.nix exists and may be preferable to point newcomers to.

Maybe it makes sense to use this in nixpkgs' dev shell instead of the default, too? Ping me on a PR, if you'd like to do that.
