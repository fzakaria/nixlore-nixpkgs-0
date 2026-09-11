From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin{,-web}: 10.11.11 -> 12.0
Date: Fri, 11 Sep 2026 12:45:10 +0000
Message-ID: <561130.c5634623447@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130#issuecomment-5634623447
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I'm not maintaining JF, I'm just a stable user like you. I don't know what the stance of maintainers is, maybe 12 backport (as a separate derivation) is an option.

But at the very least, I would expect users of the previous version should not be forced to upgrade to 12 mid-stream just to get security fixes, hence why I think some backports will have to happen regardless.
