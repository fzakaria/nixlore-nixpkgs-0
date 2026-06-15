From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ghidra: 12.0.4 -> 12.1.2
Date: Mon, 15 Jun 2026 17:47:10 +0000
Message-ID: <522475.c4710693439@nixpkgs.nixlore.dev>
In-Reply-To: <522475@nixpkgs.nixlore.dev>
References: <522475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522475#issuecomment-4710693439
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You could also open a PR against the light keeper repo. They were relatively responsive in the past
> 
> [WorksButNotTested/lightkeeper#6](https://github.com/WorksButNotTested/lightkeeper/pull/6) I opened a PR. Hopefully they will accept it quickly. Can I mark the `wasm` extension as broken since it will not build against 12.1.2?

PR merged in to lightkeeper. Simple version bump for lightkeeper in nixpkgs is all that is required to build now.
