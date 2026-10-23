From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.isFunction, lib.functionArgs: fix correctness when taking nested functors
Date: Fri, 23 Oct 2026 05:15:24 +0000
Message-ID: <574597.c6357958189@nixpkgs.nixlore.dev>
In-Reply-To: <574597@nixpkgs.nixlore.dev>
References: <574597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574597#issuecomment-6357958189
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I add a release note for this fixup?

I don't think so. I would recommend backporting to 26.05, though.
