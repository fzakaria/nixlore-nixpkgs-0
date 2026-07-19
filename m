From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stamp: init at 0-unstable-2026-07-14
Date: Sun, 19 Jul 2026 09:00:04 +0000
Message-ID: <538354.c5015122666@nixpkgs.nixlore.dev>
In-Reply-To: <538354@nixpkgs.nixlore.dev>
References: <538354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538354#issuecomment-5015122666
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> when i launch this, it stalls at a "Loading configuration" splash screen. it's still responsive and closes when i press the 'X' though, so not totally frozen.

it is still in development but already has some functionality :) you can add a _test_ mail account to Gnome Accounts in the settings, it should be detected by `stamp` and should start syncing while showing this loading screen
