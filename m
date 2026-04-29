From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: build rusty-v8 on big-parallel
Date: Wed, 29 Apr 2026 04:29:25 +0000
Message-ID: <514057.c4340796933@nixpkgs.nixlore.dev>
In-Reply-To: <514057@nixpkgs.nixlore.dev>
References: <514057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514057#issuecomment-4340796933
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in the issue linked above I can build deno on *x86_64-linux* without this PR (and given the nature of this PR there should be no difference with it), however the builds on h.n.o seem to be failing in new and unexpected ways.
If one of you (who clearly know your way around this more than I do) could check the current status, maybe even for the *aarch64* version in particular, that'd be great!
