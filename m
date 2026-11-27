From: "cktiel" <cktiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: freecad: segfault on polar pattern
Date: Fri, 27 Nov 2026 11:22:59 +0000
Message-ID: <593779.c7217008845@nixpkgs.nixlore.dev>
In-Reply-To: <593779@nixpkgs.nixlore.dev>
References: <593779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/593779#issuecomment-7217008845
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably happening because `opencascade-occt` is very outdated. I can try to update this package but I don't think I'll manage to do it as I lack the computational power to compile freecad and opencascade on my own in a reasonable amount of time.
