From: "hpfr" <hpfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmenu: set strictDeps, structuredAttrs
Date: Thu, 21 May 2026 12:12:45 +0000
Message-ID: <520763.c4508147101@nixpkgs.nixlore.dev>
In-Reply-To: <520763@nixpkgs.nixlore.dev>
References: <520763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520763#issuecomment-4508147101
X-GitHub-Login: hpfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the Guix change should be a separate commit and mentioned in the PR title? Right now it looks a bit surreptitious.

I took a look at the related issue; I’m not really familiar, but it seems reasonable if it doesn’t break the build or tests. Although it would be nice to mention in commit messages so people browsing logs or blame views don’t have to make two hops through GitHub.
