From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] js8call: replace with js8call-improved
Date: Thu, 12 Feb 2026 15:53:47 +0000
Message-ID: <489709.c3891759096@nixpkgs.nixlore.dev>
In-Reply-To: <489709@nixpkgs.nixlore.dev>
References: <489709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489709#issuecomment-3891759096
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Probably should merge it as close to unstable as possible (looks like there are only two maintainers, not three)?

Okay, I think melling was removed from the original on master but not on 25.11 so that's why the cherry-pick worked out that way. I've updated package.nix to be an exact copy.
