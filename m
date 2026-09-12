From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldb: backport export trie fixes to LLDB 22 and older
Date: Sat, 12 Sep 2026 00:18:57 +0000
Message-ID: <560288.r5184398316@nixpkgs.nixlore.dev>
In-Reply-To: <560288@nixpkgs.nixlore.dev>
References: <560288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560288#pullrequestreview-5184398316
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I did spot-check the backport against upstream, and it seems to be executed well. I assume you built for darwin (as per checkbox). And I confirmed all of them build on Linux too.

Reviewed-by: booxter <booxter@users.noreply.github.com>
