From: "Henry-Hiles" <Henry-Hiles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gradia: 1.11.1 -> 1.11.3
Date: Thu, 19 Feb 2026 15:31:00 +0000
Message-ID: <489845.c3928011633@nixpkgs.nixlore.dev>
In-Reply-To: <489845@nixpkgs.nixlore.dev>
References: <489845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489845#issuecomment-3928011633
X-GitHub-Login: Henry-Hiles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we just remove the changelog, not sure if doing it this way is allowed. Also, should adding you as a maintainer be a seperate commit?
> 
> well ig i can remove it yeah, i thought it was fine for the maintainer part i meant i added myself the the package's maintainer list, I've already been a maintainer in `lib.maintainers` for a little while so i don't think i really need to do that in a separate commit

Well, I don't mind that much, but it appears to be the convention, e.g. https://github.com/NixOS/nixpkgs/pull/491614/commits.

Also the problem with the changelog is I think it normally only shows changes in the latest version? Not sure if its a good idea to do it this way.
