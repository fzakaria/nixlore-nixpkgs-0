From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Mon, 13 Oct 2025 15:19:25 +0000
Message-ID: <442387.c3397961837@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3397961837
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that I did not block this with comment. I do think that the kind of changes that Sterni commented on (i.e. those with upper etc) are actually making things worse. If these were reverted, I won't block on this. I *am* interesting in not keeping this PR stalled, however, and from this position, I'd *lean* towards rejecting it. If you'd like to merge after addressing the feedback above, that's fine for me, too - I am not blocking myself.
