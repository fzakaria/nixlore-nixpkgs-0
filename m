From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloquinte: 0.3.1 -> 0.4.3
Date: Thu, 08 Jan 2026 15:54:48 +0000
Message-ID: <477801.c3724507656@nixpkgs.nixlore.dev>
In-Reply-To: <477801@nixpkgs.nixlore.dev>
References: <477801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477801#issuecomment-3724507656
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can't request review from package maintainer @Coloquinte through GitHub, so I'm manually pinging him, instead.

Thanks.

Since the dependency graph is something like this
coloquinte <- lemon-graph <- openroad upgrade <- librelane
, @donn or @mole99 may be interested.
