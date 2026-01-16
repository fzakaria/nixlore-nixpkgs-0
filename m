From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/mercury: handle team with external membership
Date: Fri, 16 Jan 2026 18:53:53 +0000
Message-ID: <478845.c3761367115@nixpkgs.nixlore.dev>
In-Reply-To: <478845@nixpkgs.nixlore.dev>
References: <478845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478845#issuecomment-3761367115
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, that seems reasonable. I haven't checked with the others but I think we would prefer to inline `lib.teams.mercury` (so we all continue to maintain the same packages) rather than just dropping us from the maintainers lists. (I can't speak for the others but I don't want to act as a gatekeeper here.)
