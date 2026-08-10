From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: add riscv64-linux support
Date: Mon, 10 Aug 2026 09:34:25 +0000
Message-ID: <533574.r4895410374@nixpkgs.nixlore.dev>
In-Reply-To: <533574@nixpkgs.nixlore.dev>
References: <533574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533574#pullrequestreview-4895410374
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

My riscv machines are likely too small to manage this build in any sensible time frame, maybe I'll spin them up again some time and try.

I'd like to be clear that this'll be maintained on a best-effort basis but not to expect the support we offer for main platforms 🙂 
@liberodark if you can try build the occasional deno update that'd be much appreciated.
I'll try the riscv builds on GHA again in the future, maybe they'll work (could quite easily time out though since even main platforms tend to lol)

Reviewed-by: 06kellyjac <06kellyjac@users.noreply.github.com>
