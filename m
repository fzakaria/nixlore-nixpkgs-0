From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-jsonrpc-server: drop
Date: Thu, 13 Nov 2025 14:10:22 +0000
Message-ID: <460711.c3528008856@nixpkgs.nixlore.dev>
In-Reply-To: <460711@nixpkgs.nixlore.dev>
References: <460711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460711#issuecomment-3528008856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need that package, it is dead since 5 years and not needed in tree, it can go.

But I don't like that the initial removal reason as it opens up a big arbitrariness for removing packages. I just stumbled upon this cite from Adorno so I leave that here: "Es gibt kein richtiges Leben im falschen"

Also while we are at it: reisefs is unmaintained and deprecated. We should drop the last bits from that, too.
