From: "AidanWelch" <AidanWelch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goose-cli, goose-desktop: 1.49.0 -> 1.55.0
Date: Wed, 07 Oct 2026 18:05:25 +0000
Message-ID: <569940.c6043855879@nixpkgs.nixlore.dev>
In-Reply-To: <569940@nixpkgs.nixlore.dev>
References: <569940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569940#issuecomment-6043855879
X-GitHub-Login: AidanWelch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My builds for `goose-desktop` still don't pass, but I think that is likely hardware limitations, `goose-cli` does.
> 
> Where is it stopping, tests? I've been using 1.53 for a few days now without problems.

I had a test fail when I attempted remote build, when local building it looks like a OOM error
