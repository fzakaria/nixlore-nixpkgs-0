From: "skiinganchor" <skiinganchor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresql: not possible to upgrade from postgres 16 to 17 (new default on NixOS 25.11)
Date: Fri, 02 Jan 2026 16:31:10 +0000
Message-ID: <476263.c3705731775@nixpkgs.nixlore.dev>
In-Reply-To: <476263@nixpkgs.nixlore.dev>
References: <476263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476263#issuecomment-3705731775
X-GitHub-Login: skiinganchor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bstanderline that is correct, I did you upgrade from 25.05 to 25.11.

When I set the postgres back to 16, everything is working as before. I just cannot upgrade when I go back to 17. Should I have is somehow both working as the same time? This is not exactly what is saying in the [docs](https://wiki.nixos.org/w/index.php?title=PostgreSQL#Major_upgrades).
