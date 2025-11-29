From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.splinter: fix build with lxml 6
Date: Sat, 29 Nov 2025 19:38:13 +0000
Message-ID: <465719.c3591892098@nixpkgs.nixlore.dev>
In-Reply-To: <465719@nixpkgs.nixlore.dev>
References: <465719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465719#issuecomment-3591892098
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there an upstream issue/PR about these test failures?

Not yet. But I'm gonna create one when I find the time.

> Maybe it would be easier to just disable the specific tests?

I'd be fine with that, too. I took some time to find the underlying reason for the failures, so I figured why not just write a patch. Your call though. :)
