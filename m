From: "twassman" <twassman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-beta-unwrapped: 150.0b9 -> 151.0b5
Date: Sat, 02 May 2026 22:02:48 +0000
Message-ID: <515777.c4364814976@nixpkgs.nixlore.dev>
In-Reply-To: <515777@nixpkgs.nixlore.dev>
References: <515777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515777#issuecomment-4364814976
X-GitHub-Login: twassman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could also target master, but I think that may need additional [patching for `apple-sdk`](https://github.com/NixOS/nixpkgs/blob/84a302f87ce6c7d88d37972e84bb22ce50cc769e/pkgs/build-support/build-mozilla-mach/default.nix#L335).
