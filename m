From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] by-name-overlay: enable `structuredAttrs`, `strictDeps` and `parallelBuilding` for some directories
Date: Mon, 26 Jan 2026 13:36:41 +0000
Message-ID: <483445.c3799648351@nixpkgs.nixlore.dev>
In-Reply-To: <483445@nixpkgs.nixlore.dev>
References: <483445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483445#issuecomment-3799648351
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Love to see those features (`__structuredAttrs` in particular) moving forward!

From a somewhat selfish perspective: I'm working in the same space, but I'm updating packages in a "by-subject" fashion rather than alphabetically, and I'm a bit worried if I/we will run into (even) more merge conflicts for treewide updates vs fixes for a newly enabled range.

I have no actual useful review comment on the implementation though; I'll leave that to my betters.
