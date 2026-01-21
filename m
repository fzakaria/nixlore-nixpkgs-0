From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: librewolf-unwrapped-147.0-1
Date: Wed, 21 Jan 2026 12:11:01 +0000
Message-ID: <482250.c3777758047@nixpkgs.nixlore.dev>
In-Reply-To: <482250@nixpkgs.nixlore.dev>
References: <482250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482250#issuecomment-3777758047
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be ideal to use the _build failure_ template which reminds you to check hydra. build failure is with `librewolf-unwrapped`.

https://hydra.nixos.org/build/319535369

And yes, 16 gigs is not nearly enough to build a browser these days.
