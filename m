From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams/mercury: handle team with external membership
Date: Fri, 16 Jan 2026 18:59:52 +0000
Message-ID: <478845.c3761385584@nixpkgs.nixlore.dev>
In-Reply-To: <478845@nixpkgs.nixlore.dev>
References: <478845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478845#issuecomment-3761385584
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with inlining it. I think that this particular teams entry has been unsuccessful because it's mostly served, in practice, as a roundabout way to send pings on maintenance of PRs to my coworkers who don't see the notifications in their inbox. Even with the current scope of the team, there are several areas that are maintained by separate people, so a model of putting individuals in probably works out better.
