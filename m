From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acsccid: fails to recognize smart card reader as library not found: wrong directory path /var/lib/pcsc/drivers
Date: Sun, 09 Nov 2025 18:27:15 +0000
Message-ID: <460107.c3508660376@nixpkgs.nixlore.dev>
In-Reply-To: <460107@nixpkgs.nixlore.dev>
References: <460107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460107#issuecomment-3508660376
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Last package edit by [@wolfgangwalther](https://github.com/wolfgangwalther).)

Eh, no. That was a pure refactor / treewide, that didn't change anything about the package:

https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/ac/acsccid/package.nix

That whole page only lists a single commit that might be relevant - the update, maybe?
