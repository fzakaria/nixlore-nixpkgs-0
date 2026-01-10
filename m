From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbhydra2: fix fetchedMavenDeps hash
Date: Sat, 10 Jan 2026 21:03:28 +0000
Message-ID: <475604.c3733550836@nixpkgs.nixlore.dev>
In-Reply-To: <475604@nixpkgs.nixlore.dev>
References: <475604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475604#issuecomment-3733550836
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matteo-pacini I think it's fine, I got the same hash (the one I wrote above) several times. Perhaps some minor detail about the upstream source archives changed.
But since there was an update anyway in the meantime, I'll simply create a PR for that update (with a hash that should hopefully work for the forseeable future).
