From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.m2crypto : 0.45.1 -> 0.46.2 (python 3.14 support)
Date: Fri, 09 Jan 2026 15:04:59 +0000
Message-ID: <478186.c3729289158@nixpkgs.nixlore.dev>
In-Reply-To: <478186@nixpkgs.nixlore.dev>
References: <478186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478186#issuecomment-3729289158
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you concerned that bugwarrior, et. al., are insufficiently ready in their current state?

I'm not particularly concerned about these packages but I'm concerned about nixpkgs in general if unstable versions are used for no good reason.

> P.S. Python 3.14 is now the default in nixpkgs and there's a massive effort to have 3.14 fully in place for the 26.05 release.

I don't see what this has to do with individual packages using older python versions when the upstream hasn't released 3.14 support yet.
