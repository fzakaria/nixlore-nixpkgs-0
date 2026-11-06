From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: enable structuredAttrs for some dependencies
Date: Fri, 06 Nov 2026 10:44:26 +0000
Message-ID: <583105.c6683005000@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105#issuecomment-6683005000
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please elaborate why now? This will cause 2 chromiums, 1 chromedriver and 1 electron to rebuild. I can offer you to bundle this with other changes I have in my local worktree, but what's so urgent about this if you are already working on getting a treewide variant of this merged to staging anyway?
