From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-conduit: 0.10.7 -> 0.10.8
Date: Sat, 16 Aug 2025 08:55:54 +0000
Message-ID: <433559.c3193510022@nixpkgs.nixlore.dev>
In-Reply-To: <433559@nixpkgs.nixlore.dev>
References: <433559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433559#issuecomment-3193510022
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Because I'm not a maintainer of the package so I wanted to give them the time to make any extra tests that I don't know about.

Makes sense. I had thought this doesn't apply for security related updates, but the guidelines actually say this:

> For most packages, we expect committers to wait at least a week before merging changes not endorsed by a package maintainer (which may be themselves). This should leave enough time for the maintainers to provide feedback.
> [...]
> In case of critical security updates, the [security team](https://nixos.org/community/teams/security) might override these heuristics in order to get the fixes in as fast as possible.

So this "exception" only applies to the security team and I should have waited for maintainer feedback as well.
