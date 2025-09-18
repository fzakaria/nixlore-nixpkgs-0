From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: documentation: General advice on handling package name conflicts
Date: Thu, 18 Sep 2025 20:23:14 +0000
Message-ID: <443984.c3309568253@nixpkgs.nixlore.dev>
In-Reply-To: <443984@nixpkgs.nixlore.dev>
References: <443984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/443984#issuecomment-3309568253
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a good question. 
For the linked case, perhaps we could use `vesta-viewer`, `vesta-crystal`  or another similarly descriptive name?

I'm also curious if there is a documented way to handle these naming conventions.

Some examples I found, each with a different pattern:

- [star and s-tar](https://search.nixos.org/packages?channel=unstable&query=star)
- [amber, amber-secret, amber-lang and google-amber](https://search.nixos.org/packages?channel=unstable&query=amber)
