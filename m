From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve{,studio}: 20.0 -> 20.0.1
Date: Mon, 04 Aug 2025 18:14:52 +0000
Message-ID: <427309.c3151877813@nixpkgs.nixlore.dev>
In-Reply-To: <427309@nixpkgs.nixlore.dev>
References: <427309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427309#issuecomment-3151877813
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Whats the state of the package w.r.t. [#427309 (comment)](https://github.com/NixOS/nixpkgs/pull/427309#issuecomment-3146170783)? Is this a build issue, a runtime issue or what?

@pbsds I did not dig further, just didn't have time yet. All I know is that nixpkgs-review locally runs OK, but fails when run from Github Actions. This is a build-time issue. I tried to look at old PRs to see if this issue came up before, but I didn't see anything obvious.
