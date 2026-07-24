From: "c4patino" <c4patino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsuae: switch dependency from gtk2 to gtk3
Date: Fri, 24 Jul 2026 16:59:08 +0000
Message-ID: <545070.c5072346831@nixpkgs.nixlore.dev>
In-Reply-To: <545070@nixpkgs.nixlore.dev>
References: <545070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545070#issuecomment-5072346831
X-GitHub-Login: c4patino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just checked, this code does even not depend on any version of GTK, so we can cleanup gtk

Ah, cleaned it up. I didn't actually check the source code for the repo, I just checked if it compiled and worked if I switched it to GTK3 :sweat_smile:
