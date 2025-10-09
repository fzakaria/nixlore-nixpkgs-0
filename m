From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: `withAddons` causes spurious config update warnings
Date: Thu, 09 Oct 2025 03:10:02 +0000
Message-ID: <447179.c3383891197@nixpkgs.nixlore.dev>
In-Reply-To: <447179@nixpkgs.nixlore.dev>
References: <447179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447179#issuecomment-3383891197
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't super recommend setting the version automatically, since the config format may change between versions. That's why they specify it.
Anyway, I'm closing this, since it seems like your problem is solved. I'll take a look at your PR soon.
