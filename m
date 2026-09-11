From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.11.11 -> 12.0
Date: Fri, 11 Sep 2026 12:31:08 +0000
Message-ID: <561130.c5634467929@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130#issuecomment-5634467929
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Thomasdezeeuw you can pull 12 from unstable.

For stable, I think the right path is figuring out which patches are security fixes and see if they can be backported. (I was planning to do it unless someone is already looking into it.)
