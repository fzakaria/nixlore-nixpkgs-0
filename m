From: "wyndon" <wyndon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] faugus-launcher: 1.22.8 -> 2.0.6
Date: Mon, 20 Jul 2026 19:37:46 +0000
Message-ID: <543611.c5026411865@nixpkgs.nixlore.dev>
In-Reply-To: <543611@nixpkgs.nixlore.dev>
References: <543611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543611#issuecomment-5026411865
X-GitHub-Login: wyndon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting a bunch of these errors with gamemode enabled in a game's settings :

`gamemodeauto: dlopen failed - libgamemode.so: cannot open shared object file: No such file or directory`

Was probably already the case before, but we should add support for gamemode.
