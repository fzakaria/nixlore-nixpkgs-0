From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Fri, 27 Feb 2026 09:59:52 +0000
Message-ID: <489526.c3971938174@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-3971938174
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the submission. I'll give this a trial at some point later today.

One thing I'd note is I expect the builds take a significant amount of time & with the proliferation of librusty_v8 copies now I really don't want there to be more than like 3 versions at a time.
We may still want a fetcher for prebuilt statics.
