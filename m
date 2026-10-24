From: "SirWrexes" <SirWrexes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sat, 24 Oct 2026 16:54:10 +0000
Message-ID: <575192.c6386950846@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6386950846
X-GitHub-Login: SirWrexes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like `openrazer` was fixed by [#576293](https://github.com/NixOS/nixpkgs/pull/576293) so you just need a temporary fix in your config until it reaches unstable.

Been trying to get the patch to work to no avail since yesterday. Made a Discourse post detailing my struggle, as mentioned by the bot above.
Edit: It's fixed and it was I who did an oopsie at the same time as updating. Mea culpa.
